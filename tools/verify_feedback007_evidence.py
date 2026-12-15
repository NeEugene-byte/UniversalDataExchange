"""Independent validators for the final sequential regression run."""
import json
from package_feedback007 import CORE, LOADING, suite_directory, rel
from verify_feedback_evidence import verify as feedback
from verify_stage53 import verify as stage53
from verify_destinations import verify as destinations
from verify_loading import verify as loading

paths = {
    'feedback': suite_directory('regression', r'REGRESSION_EVIDENCE\|([^\r\n]+)'),
    'stage53': suite_directory('stage53', r'^([A-Za-z]:[^\r\n]*evidence/stage53-tests-[^\r\n]+)$'),
    'destinations': suite_directory('destinations', r'^([A-Za-z]:[^\r\n]*evidence/stage53-destinations-[^\r\n]+)$'),
}
feedback(paths['feedback'])
stage53(paths['stage53'], loading=True)
destinations(paths['destinations'])
loading(LOADING)
(CORE/'regression-verification.json').write_text(json.dumps(dict(status='PASS',paths={k:rel(v) for k,v in paths.items()},loading=rel(LOADING)),ensure_ascii=False,indent=2),encoding='utf-8')
