import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2001-11-27 선고 99두10131 (법인세등및부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-27_99두10131.md` (sha256 `a60ff69222d2cf96…`).
문장 대장: `docs/cit52/ledger/99두10131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C99Du10131

namespace I2

/-!
## 쟁점 99두10131-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s19] 원문: "원고의 위 영업권 양도에 따른 행위계산이 시행령 제46조 제2항 제4호 또는 제9호 소정의 부당행위계산에 해당하지 아니한다고 판단한 결론은 정당하고"

**미증명** (circular): 다툰 점은 영업권을 대가를 따로 받지 않고 합작회사에 양도한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 저가양도(제4호)도 이익 분여(제9호)도 아니라는 판단(s18)은 합리성 판단에서 끌어낸 것이고 결론과 같은 말이다. 영업권이 주식발행초과금 2,081,632,653원의 납입에 갈음한 것이라는 판단은 있으나 영업권의 시가를 법원이 정하지 않았다(s19).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s18] 원문: "위 영업권을 에이텔에 양도함으로써" -/
  f3 : w.form = .transfer
  /-- [s16] 원문: "에이텔의 발행주식 112만 주 중 51%를 원고가, 49%를 텔스트라가 인수하여" -/
  f4 : ∃ r d, Tie.investee r 510 d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "위와 같은 거래행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성이 결여된 비정상적인 것이라고 할 수 없고" -/
  a1 : ¬ ¬ w.rational
  /-- [s18] 원문: "납입을 면한 이익을 원고의 출자자 등에게 분여한 것으로 볼 수도 없어" -/
  a2 : ¬ w.benefitConferred

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    tiesFromTaxpayer := [.investee none 510]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨none, false, by simp [model]⟩⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C99Du10131
