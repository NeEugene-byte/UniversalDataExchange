"""Small synthetic fixtures; never extract unsafe ZIP paths or contact the network."""
import hashlib
import io
import json
import warnings
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parents[1] / 'experiments/safety-fixtures/v1'
root.mkdir(parents=True, exist_ok=True)
manifest = {}
def store(name, data, expected):
    target = root / name
    if target.exists() and target.read_bytes() != data:
        raise RuntimeError(f'Refusing to overwrite differing fixture: {target}')
    if not target.exists():
        target.write_bytes(data)
    manifest[name] = {'sha256': hashlib.sha256(data).hexdigest(), 'expected': expected, 'bytes': len(data)}
def archive(name, entries, expected):
    buffer = io.BytesIO()
    with warnings.catch_warnings():
        warnings.simplefilter('ignore', UserWarning)  # Deliberate duplicate fixture.
        with zipfile.ZipFile(buffer, 'w', compression=zipfile.ZIP_DEFLATED) as output:
            for path, data in entries:
                entry = zipfile.ZipInfo(path, date_time=(2026, 12, 13, 0, 0, 0))
                entry.compress_type = zipfile.ZIP_DEFLATED
                output.writestr(entry, data)
    store(name, buffer.getvalue(), expected)

archive('valid.zip', [('Manifest.xml', b'<Probe/>'), ('Data/part-000001.xml', b'<Values/>')], 'OK')
for name, path in [('traversal','../outside.txt'), ('absolute','C:/outside.txt'),
                   ('rooted','/outside.txt'), ('nested','Data/../outside.txt'),
                   ('backslash',r'Data\..\outside.txt')]:
    archive(name+'.zip', [(path, b'synthetic')], 'PATH')
archive('duplicate.zip', [('Manifest.xml', b'first'), ('Manifest.xml', b'second')], 'DUPLICATE')
archive('case-duplicate.zip', [('Manifest.xml', b'first'), ('manifest.XML', b'second')], 'DUPLICATE')
archive('unknown.zip', [('payload.bsl', b'NOT EXECUTABLE; fixture only')], 'NAME')
archive('oversize.zip', [('Manifest.xml', b'x'*131072)], 'SIZE')
archive('ratio.zip', [('Manifest.xml', b'x'*16000)], 'RATIO')
store('corrupt.zip', b'PK\x03\x04broken', 'ZIP')
store('valid.xml', '<Values><String>&lt;&amp;тест</String><Number>1.25</Number></Values>'.encode('utf-8'), 'OK')
store('malformed.xml', b'<Values><String></Values>', 'XML')
store('unknown.xml', b'<Values><Unexpected/></Values>', 'NAME')
store('deep.xml', (('<Values>'*12) + ('</Values>'*12)).encode(), 'DEPTH')
store('internal-dtd.xml', b'<!DOCTYPE Values [<!ENTITY x "synthetic">]><Values><String>&x;</String></Values>', 'DTD')
canary = root / 'canary.txt'
store('canary.txt', b'LOCAL_SYNTHETIC_MARKER_ONLY', 'not-input')
store('external-dtd.xml', ('<!DOCTYPE Values [<!ENTITY x SYSTEM "'+canary.as_uri()+'">]>'
      '<Values><String>&x;</String></Values>').encode('utf-8'), 'DTD')
store('large.xml', b'<Values><String>'+b'a'*8192+b'</String></Values>', 'SIZE')
store('hash-original.bin', bytes(range(256)), 'hash')
store('hash-changed.bin', bytes(range(255))+b'\x00', 'hash-mismatch')
store('hash-original.sha256', hashlib.sha256(bytes(range(256))).hexdigest().encode('ascii'), 'expected-hash')
(root / 'manifest.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding='utf-8')
print(f'{len(manifest)} small fixtures -> {root}')
