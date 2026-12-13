"""Read selected pages from the installed platform help; no platform changes."""
import html
import io
import re
import struct
import sys
import zipfile
from pathlib import Path

def block(data, offset):
    result = bytearray()
    remaining = None
    visited = set()
    while offset != 0x7fffffff:
        if offset in visited:
            raise ValueError('Block cycle')
        visited.add(offset)
        total, capacity, following = [int(p, 16) for p in data[offset:offset+31].split()]
        if remaining is None:
            remaining = total
        size = min(capacity, remaining)
        result.extend(data[offset+31:offset+31+size])
        remaining -= size
        if not remaining:
            return bytes(result)
        offset = following
    raise ValueError('Truncated block')

def archive(path):
    data = Path(path).read_bytes()
    directory = block(data, 16)
    for pos in range(0, len(directory), 12):
        head, body, _ = struct.unpack_from('<III', directory, pos)
        name = block(data, head)[20:].decode('utf-16le').rstrip('\0')
        if name == 'FileStorage':
            return zipfile.ZipFile(io.BytesIO(block(data, body)))
    raise ValueError('FileStorage missing')

if __name__ == '__main__':
    source, pattern, output = sys.argv[1:]
    result = []
    with archive(source) as pages:
        for name in pages.namelist():
            if name.endswith('.html') and re.search(pattern, name, re.I):
                raw = pages.read(name)
                try:
                    decoded = raw.decode('utf-8-sig')
                except UnicodeDecodeError:
                    decoded = raw.decode('cp1251')
                clean = html.unescape(re.sub('<[^>]+>', ' ', decoded))
                result.append(name + '\n' + re.sub(r'\s+', ' ', clean) + '\n')
    Path(output).write_text('\n'.join(result), encoding='utf-8')
    print(f'{len(result)} pages -> {output}')
