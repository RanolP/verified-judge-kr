import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1965-06-29 선고 65오1 (부정 수표 단속법 위반)

원문: precedent-kr `형사/대법원/대법원_1965-06-29_65오1.md` (sha256 `fb02069db1b9f8ce…`).
문장 대장: `docs/badcheck2/ledger/65오1.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C65O1

namespace I1

/-!
## 쟁점 65오1-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "피고인에게 대한 본건 공소사실에 있어서도 피고인의 고의를 필요로 한다고 해석함이 타당한 바 위와 같은 법적견해에 의하여 판단한 원판결은 정당하고"

**미증명** (court_undetermined): 고의가 필요하다는 해석만 판단했다. 인정사실이 없고 그 사건에서 죄가 성립하는지의 결론도 이 판결에 적혀 있지 않다.
-/

end I1

end VJK.Crim.BadCheck.Cases.C65O1
