import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1973-12-11 선고 73도1133 (관세법위반)

원문: precedent-kr `형사/대법원/대법원_1973-12-11_73도1133.md` (sha256 `504bf02298d82e1f…`).
문장 대장: `docs/confisc48/ledger/73도1133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C73Do1133

namespace I1

/-!
## 쟁점 73도1133-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s12] 원문: "피고인에 대한 형의 선고를 유예하면서 그 판시 관세포탈로 인하여 피고인이 취득한 물건을 몰수한 조치는 적법하다고 본다"

**미증명** (no_facts): 쟁점인 부가성(NexusOk)은 증명된다. 몰수의 근거 조항을 말하는 구절이 없다(참조조문도 형법 제49조와 제59조뿐이다). 관세법이 근거라면 Basis에 없다. 근거 조항을 모르면 대상 요건(ObjectOk)을 정할 수 없고, 물건의 소유를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "징역1년의 주형은 그 선고를 유예하면서" -/
  f1 : w.crimeFact = some .suspended
  /-- [s9] 원문: "징역1년의 주형은 그 선고를 유예하면서" -/
  f2 : w.mainSuspended = some true
  /-- [s8] 원문: "피고인이 취득한 물건(압수된 물품)" -/
  f3 : w.asset = some .tangible
  /-- [s8] 원문: "그 관세포탈로 인하여 피고인이 취득한 물건(압수된 물품)을 몰수한다고 하였음은 정당하고" -/
  f4 : w.link = some .acquired
  /-- [s8] 원문: "(압수된 물품)" -/
  f5 : w.state = some .present

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NexusOk w := by
  exact Or.inr (Or.inl hf.f1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeFact := some .suspended
    mainSuspended := some true
    asset := some .tangible
    link := some .acquired
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C73Do1133
