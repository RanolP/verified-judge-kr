import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2003-11-13 선고 2002다57935 (건물철거등)

원문: precedent-kr `민사/대법원/대법원_2003-11-13_2002다57935.md` (sha256 `d80f6f3887a8a968…`).
문장 대장: `docs/coown265/ledger/2002다57935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2002Da57935

namespace I1

/-!
## 쟁점 2002다57935-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s21] 원문: "이 부분 청구를 거절할 수는 없는 것이 원칙이라고 할 것"

**미증명** (vocab_gap): 피고는 2분의 1 지분의 취득시효가 완성되어 장차 공유지분을 취득할 뿐인 점유자이고, 원고도 아직은 단독 등기명의자다. w.party와 w.claimantCoOwner는 지금 공유자인지를 말하므로 장차 공유자가 될 관계를 옮길 수 없다. 사용에 관한 협의가 없었다고 인정한 구절도 없다(협의 없이는 독점사용할 수 없다는 법리만 있다). 철거·인도청구가 권리남용이 아니라는 판단도 규칙에 없다.
-/

end I1

end VJK.Civil.CoOwnership.Cases.C2002Da57935
