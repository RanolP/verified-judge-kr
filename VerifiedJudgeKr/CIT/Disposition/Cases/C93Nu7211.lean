import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1994-11-18 선고 93누7211 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-11-18_93누7211.md` (sha256 `bf32699fba507b8e…`).
문장 대장: `docs/cit67/ledger/93누7211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C93Nu7211

namespace I1

/-!
## 쟁점 93누7211-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s22] 원문: "법인세의 과세표준인 소득과 소득처분할 익금산입액의 범위를 혼동한 위법이 있어"

**미증명** (vocab_gap): 다툼은 소득처분 금액에서 대응경비·인정경비·대여금 지출액을 빼야 하는지(금액 범위)다. 규칙은 유형의 사외유출 여부만 말하고 금액 범위를 말하지 않는다.
-/

end I1

end VJK.CIT.Disposition.Cases.C93Nu7211
