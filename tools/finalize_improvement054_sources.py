"""Preserve original tracked text encodings/newlines; disable historical one-shot editors."""
import subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
archival=['implement_improvement054_b.py','implement_improvement054_v.py','implement_improvement054_g.py','finish_improvement054_v.py','complete_improvement054_metrics.py','complete_improvement054_coverage.py']
guard='raise SystemExit("Архивный однократный редактор уже применён. Для сборки используйте tools/next.ps1 -Action Build.")\n'
for name in archival:
    p=ROOT/'tools'/name
    s=p.read_text(encoding='utf-8-sig')
    if not s.startswith(guard):p.write_text(guard+s,encoding='utf-8-sig')
p=ROOT/'tools/implement_improvement054.py'
s=p.read_text(encoding='utf-8-sig').replace("if __name__=='__main__': front_a()", "if __name__=='__main__':\n    "+guard.strip())
p.write_text(s,encoding='utf-8-sig')
changed=subprocess.check_output(['git','diff','--name-only','-z'],cwd=ROOT).decode('utf-8').split('\0')
for name in filter(None,changed):
    p=ROOT/name
    if p.suffix not in {'.py','.bsl','.md','.json','.xml','.ps1'}:continue
    original=subprocess.check_output(['git','show','HEAD:'+name],cwd=ROOT)
    text=p.read_text(encoding='utf-8-sig')
    ending='\r\n' if original.count(b'\r\n')>original.count(b'\n')/2 else '\n'
    encoded=text.replace('\r\n','\n').replace('\n',ending).encode('utf-8')
    if original.startswith(b'\xef\xbb\xbf'):encoded=b'\xef\xbb\xbf'+encoded
    p.write_bytes(encoded)
print('Preserved tracked text formats; source tree retained without deletions.')
