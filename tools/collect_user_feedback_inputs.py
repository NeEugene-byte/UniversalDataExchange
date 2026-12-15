"""Resolve only fresh final-binary protocols for the corrective delivery."""
import json
from pathlib import Path
import re
from package_loading import ROOT, sha, rel

out = ROOT / 'evidence/user-feedback-feedback-20261215-01'
digest = sha(ROOT / 'build/next/Арт_ПроектОбменаДанными.epf')
result = {}
for mode, key, prefix in [('stage53','stage53','stage53-tests-'),('destinations','destinations','stage53-destinations-'),('regression','regression','feedback-run-')]:
    fingerprints = sorted(out.glob(f'binary-{mode}-*.json'),key=lambda p:p.stat().st_mtime_ns)
    fingerprint = next(p for p in reversed(fingerprints) if json.loads(p.read_text(encoding='utf-8-sig'))['product'] == digest)
    stamp = fingerprint.stem.removeprefix('binary-' + mode + '-')
    protocol = (out / f'{mode}-{stamp}.txt').read_text(encoding='utf-8-sig')
    paths = re.findall(r'[A-Z]:[\\/][^\r\n|]*' + prefix + r'[^\r\n|]*',protocol)
    if len(paths) != 1:
        raise ValueError('No unique actual protocol path: ' + mode)
    result[key] = rel(Path(paths[0]).resolve())
roundtrips = []
for p in (ROOT / 'build/next').glob('stage53-roundtrip-*/verification.json'):
    data = json.loads(p.read_text(encoding='utf-8-sig'))
    if data['canonicalDumpEqual'] and all(data['authoredModulesPreserved'].values()):
        module = p.parent / 'first/Арт_ПроектОбменаДанными/Forms/Арт_МастерПравила/Ext/Form/Module.bsl'
        # Dumped BSL is the exact authoritative module, not an earlier passing roundtrip.
        authored = ROOT / 'src_next/forms/МастерПравила.bsl'
        if module.read_text(encoding='utf-8-sig').replace('\r\n','\n').rstrip() == authored.read_text(encoding='utf-8-sig').replace('\r\n','\n').rstrip():
            roundtrips.append(p)
result['roundtrip'] = rel(max(roundtrips,key=lambda p:p.stat().st_mtime_ns))
result['loading'] = 'evidence/loading-feedback-20261215-01'
result['laboratoryConfigs'] = [
    'build/stage53-config-feedback-20261215-01',
    'build/registrar-config-audit-feedback-core-20261215-02',
    'build/registrar-config-feedback-refs-20261215-02',
    'build/loading-config-feedback-20261215-01-source',
    'build/loading-config-feedback-20261215-01-target',
    'build/ui-config-feedback-20261215-01',
    'build/stage53-compile-config-feedback-20261215-final02',
]
result['laboratoryConfigs'] += [rel(p) for p in (ROOT / 'build').glob('user-feedback-ui-*') if p.is_dir()]
result['additionalFiles'] = ['build/next/Арт_ПроектОбменаДаннымиТесты.epf']
(out / 'package-inputs.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False,indent=2))
