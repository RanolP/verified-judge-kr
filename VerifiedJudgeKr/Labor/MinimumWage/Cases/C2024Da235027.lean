import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-09-12 선고 2024다235027 (임금·운송수입금등)

원문: precedent-kr `민사/대법원/대법원_2024-09-12_2024다235027_235034.md` (sha256 `fb3d63be3780b77f…`).
문장 대장: `docs/minwage6/ledger/2024다235027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da235027

namespace I1

/-!
## 쟁점 2024다235027-1 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s17] 원문: "원심판단과 같이 유효한 부제소합의가 성립되었다고 보기 어렵다"

**미증명** (rule_gap): 의사해석(확약서 문언에 이미 제기된 소의 취하·소급 적용·정산이 없다는 점 등)으로 합의의 성립을 부정한 판단이다. 규칙(WaiverVoid)은 약정의 모양에 따른 효력만 정하고 성립 여부의 해석 법리를 담지 않는다. 확약서는 근로자 개인이 쓴 것이어서 unionWaivesAccrued에도 해당하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고의 촉탁직 택시운전근로자로 근무하여 왔고" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다235027-2 — 검증용(사후 검증)

법원의 결론: 차액 청구를 막는 약정으로서 효력이 없다
[s28] 원문: "그 부제소합의는 특별한 사정이 없는 한 무효이다"

이 판결이 스스로 세운 법리로 증명함: waiver_advance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "아직 구체적으로 발생하지 않는 최저임금 미달액 채권에 대하여 사전에 포기하거나 그에 관한 민사상 소송을 제기하지 않겠다는 것" -/
  f1 : w.waiver = some .advanceWaiver

theorem holding (w : World) (hf : Findings w) : ¬ w.special → WaiverVoid w := by
  exact fun hs => Or.inr (Or.inr (Or.inr ⟨hf.f1, hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waiver := some .advanceWaiver }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2024Da235027
