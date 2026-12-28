import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2013-04-11 선고 2010도1388 (의료법위반)

원문: precedent-kr `형사/대법원/대법원_2013-04-11_2010도1388.md` (sha256 `feab7855a2937eea…`).
문장 대장: `docs/med66/ledger/2010도1388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2010Do1388

namespace I1

/-!
## 쟁점 2010도1388-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "원심판결 중 피고인에 대한 유죄 부분을 파기하고 그 부분 사건을 다시 심리·판단하게 하기 위하여 이를 원심법원에 환송한다"

**미증명** (court_undetermined): 전화 진찰이라는 사정만으로 '직접 진찰'이 아니라고 볼 수 없다는 법리를 세우고 유죄 부분을 파기환송했을 뿐, 위반이 없다고 확정하지 않았다. 환자들이 이전에 1회 이상 방문해 진료를 받았고 전화 통화로 진료했다는 내용은 공소사실을 소개하는 구절(s28)에만 있어 인정사실로 옮기지 않았다.
-/

end I1

end VJK.Admin.MedicalLicense.Cases.C2010Do1388
