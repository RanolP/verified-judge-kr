import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2017-02-03 선고 2014두14228 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-02-03_2014두14228.md` (sha256 `f986c5aaad859a28…`).
문장 대장: `docs/inh60/ledger/2014두14228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2014Du14228

namespace I1

/-!
## 쟁점 2014두14228-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s24] 원문: "피고가 한 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: absorbed_subsidiary_as_merger
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s18] 원문: "VI는 2003. 7. 3. 남영산업의 주식은 그대로 둔 채 원고가 보유한 주식 150,040주 중 131,040주만을 1주당 미화 50달러에 감자" -/
  f2 : w.baseDate = 20030703
  /-- [s25] 원문: "미국의 비상장회사인 VI의 주식" -/
  f3 : w.asset = .unlistedShare
  /-- [s25] 원문: "피고가 미국의 비상장회사인 VI의 주식 가액을 평가할 때 구 상증세법 시행령 제54조 제1항의 보충적 평가방법에 의하면서도" -/
  f4 : w.method = .supplementary
  /-- [s23] 원문: "VI의 순손익가치만으로 이 사건 유상감자 당시의 VI 주식 가액을 평가하면 1주당 미화 83.51달러가 되는데도" -/
  f5 : w.profitBasis = some .pastThreeYears
  /-- [s24] 원문: "CT의 완전모회사이자 사실상 유일한 채권자인 VI가 이 사건 유상감자 직전에 CT를 청산하여 그 자산과 부채를 그대로 승계한" -/
  f6 : w.subsidiaryAbsorbed = true
  /-- [s22] 원문: "VI는 재무제표에 2003. 6. 18.자로 CT와 합병하였다고 기재하면서 CT의 자산만큼 자신의 자산을 증가시키고" -/
  f7 : w.absorbedOn = some 20030618

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ProfitBasisMisused w := by
  intro hs
  have hb := hf.f2
  exact ⟨by simp [NewLaw, hf.f1], by rw [hb]; decide, by rw [hb]; decide, hf.f3, Or.inr (Or.inl ⟨hf.f6, _, hf.f7, by rw [hb]; decide, by rw [hb]; decide⟩), Or.inl hf.f5, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20030703
    asset := .unlistedShare
    method := .supplementary
    profitBasis := some .pastThreeYears
    subsidiaryAbsorbed := true
    absorbedOn := some 20030618 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2014Du14228
