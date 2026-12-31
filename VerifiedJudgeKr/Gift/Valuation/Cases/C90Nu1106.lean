import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-06-08 선고 90누1106 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-08_90누1106.md` (sha256 `f5b11284ed1ed5ff…`).
문장 대장: `docs/inh60/ledger/90누1106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu1106

namespace I1

/-!
## 쟁점 90누1106-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "피고가 위 대지의 상속재산으로서의 가액을 평가함에 있어서 위 각 근저당권이 담보하는 채권의 최고액을 기준으로 한 것이 어차피 위법한 것이라는 결론에 있어서는 마찬가지어서"

이 판결이 스스로 세운 법리로 증명함: pledge_at_base
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "원고들의 피상속인인 소외인이 사망함으로써 이 사건 상속이 개시된" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "이 사건 상속이 개시된 1984.10.21." -/
  f3 : w.baseDate = 19841021
  /-- [s13] 원문: "위 대지에 관하여 위 각 근저당권이 설정되었음이 명백하여" -/
  f4 : w.asset = .land
  /-- [s13] 원문: "1986.3.7.부터 7.16.까지 사이에 위 대지에 관하여 위 각 근저당권이 설정되었음이 명백하여" -/
  f5 : ∃ d, w.pledge = some (.setOn d) ∧ 19860307 ≤ d
  /-- [s13] 원문: "피고가 위 대지의 상속재산으로서의 가액을 평가함에 있어서 위 각 근저당권이 담보하는 채권의 최고액을 기준으로 한 것" -/
  f6 : w.claimUsed = true

theorem holding (w : World) (hf : Findings w) : PledgeMisused w := by
  obtain ⟨d, hd, h1⟩ := hf.f5
  refine ⟨hf.f6, fun h => ?_⟩
  refine not_pledged_of_later hd ?_ h.1
  rw [hf.f3]
  exact Nat.lt_of_lt_of_le (by decide) h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19841021
    asset := .land
    pledge := some (.setOn 19860307)
    claimUsed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C90Nu1106
