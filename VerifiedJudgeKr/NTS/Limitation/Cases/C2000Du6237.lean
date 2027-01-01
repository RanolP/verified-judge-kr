import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2002-07-23 선고 2000두6237 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-23_2000두6237.md` (sha256 `80a60f7006021351…`).
문장 대장: `docs/nts26/ledger/2000두6237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2000Du6237

namespace I1

/-!
## 쟁점 2000두6237-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s11] 원문: "제척기간을 도과한 위법이 없다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: ruling_cures_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 처분은 종전처분 취소소송에 대한 판결이 확정된 날로부터 1년 내에" -/
  f1 : ∃ r, w.rulingFinal = some r ∧ w.assessed ≤ r + 10000
  /-- [s8] 원문: "종전처분을 전부 취소하는 판결이 확정되고" -/
  f2 : w.rulingGranted = true
  /-- [s8] 원문: "원고들이 제기한 1988년도 내지 1992년도 귀속분 종합소득세 및 방위세 부과처분(아래에서는 '종전처분'이라고 한다) 취소소송" -/
  f3 : w.rulingParty = true
  /-- [s8] 원문: "그 돈을 이자소득으로 보고 종전처분의 부과세액을 한도로 하여 다시 원고들에게 이 사건 종합소득세 등 부과처분을 하였으므로" -/
  f4 : w.rulingSamePeriod = true
  /-- [s8] 원문: "원고들이 소외 1로부터 받은 돈이 부동산임대소득이 아니라 이자소득이라는 이유로 종전처분을 전부 취소하는 판결이 확정되고" -/
  f5 : w.rulingGround = some .incomeKind
  /-- [s8] 원문: "그 돈을 이자소득으로 보고 종전처분의 부과세액을 한도로 하여 다시 원고들에게" -/
  f6 : w.redoneAsRuled = true
  /-- [s8] 원문: "원고들이 소외 1로부터 받은 돈이 부동산임대소득이 아니라 이자소득이라는 이유로 종전처분을 전부 취소하는 판결이 확정되고, 그에 따라 피고들이 그 돈을 이자소득으로 보고" -/
  f7 : w.sameBase = true

theorem holding (w : World) (hf : Findings w) : RulingSpecial w := by
  obtain ⟨r, hr, h1⟩ := hf.f1
  exact ⟨r, hr, h1, hf.f2, hf.f3, hf.f4, Or.inr ⟨hf.f7, Or.inr ⟨hf.f5, hf.f6⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rulingFinal := some 20000101
    rulingGranted := true
    rulingParty := true
    rulingSamePeriod := true
    rulingGround := some .incomeKind
    redoneAsRuled := true
    sameBase := true }

theorem consistent : Findings model := by
  exact ⟨⟨20000101, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2000Du6237
