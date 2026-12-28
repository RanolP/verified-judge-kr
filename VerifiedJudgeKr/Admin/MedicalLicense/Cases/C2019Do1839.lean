import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2019-05-30 선고 2019도1839 (의료법위반·사기)

원문: precedent-kr `형사/대법원/대법원_2019-05-30_2019도1839.md` (sha256 `068d169a87dd61b8…`).
문장 대장: `docs/med66/ledger/2019도1839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2019Do1839

namespace I1

/-!
## 쟁점 2019도1839-1 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s15] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 사기죄의 성립에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 이 판결은 사기죄의 성립만 판단했고 이 영역의 규칙(자격정지·면허취소·중복 개설)에는 사기죄와 요양급여비용 청구 자격이 없다. 판결문에 구체적인 인정사실도 없다.
-/

end I1

end VJK.Admin.MedicalLicense.Cases.C2019Do1839
