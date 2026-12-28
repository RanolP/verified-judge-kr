import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2005-07-15 선고 2003도4293 (특정경제범죄가중처벌등에관한법률위반(수재등))

원문: precedent-kr `형사/대법원/대법원_2005-07-15_2003도4293.md` (sha256 `0060b1b3b3df71ec…`).
문장 대장: `docs/confisc48/ledger/2003도4293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2003Do4293

namespace I1

/-!
## 쟁점 2003도4293-1 — 보정용

법원의 결론: 가액 산정의 시점이 옳다
[s14] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: value_lowest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 4,000주만의 처분가액을 정확히 산정할 수 없으므로, 피고인에게 가장 유리하게 시가가 가장 낮을 때를 기준으로 하여" -/
  f1 : w.valuedAt = some .lowestUnknownSale
  /-- [s13] 원문: "판결 선고 전에 이미 모두 처분되어 금전으로 환가된 만큼" -/
  f2 : w.state = some .gone

theorem holding (w : World) (hf : Findings w) : TimeRight w := by
  exact Or.inr (Or.inr (Or.inl hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedAt := some .lowestUnknownSale
    state := some .gone }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2003Do4293
