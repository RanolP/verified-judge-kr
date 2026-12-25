import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-12-26 선고 90누3751 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-26_90누3751.md` (sha256 `2bc79c1e7752082e…`).
문장 대장: `docs/cit67/ledger/90누3751.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C90Nu3751

namespace I2

/-!
## 쟁점 90누3751-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s14] 원문: "대응하는 매입금액을 공제한 나머지 금액에 대해서만 대표자에 대한 인정상여처분을 하여야 한다고 판단하여"

**미증명** (vocab_gap): 다툼은 상여처분 대상이 매출누락액 전액인지 매입가액을 뺀 차익인지(금액 범위)다. 규칙은 유형의 사외유출 여부만 말하고 금액 범위를 말하지 않는다. 사외유출만 증명하면 원심(차익 유출)도 만족하는 약한 목표가 된다. 특별사정은 심리하지 않아 환송되었다.
-/

end I2

end VJK.CIT.Disposition.Cases.C90Nu3751
