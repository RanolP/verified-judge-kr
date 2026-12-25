import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2020-06-18 선고 2016두43411 (양도소득세등경정거부처분취소[특수관계인 사이의 상장주식 양도로 인한 양도소득세 산정과 관련하여 양도대상 상장주식의 시가를 상속세 및 증여세법을 준용하여 산정하도록 한 소득세법 시행령 규정의 효력이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2020-06-18_2016두43411.md` (sha256 `8ff5f93f0cc9fb87…`).
문장 대장: `docs/pit101/ledger/2016두43411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2016Du43411

namespace I2

/-!
## 쟁점 2016두43411-2 — 검증용(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s91] 원문: "원심의 이러한 판단은 정당"

**미증명** (rule_gap): 합리성(부당성)이 다툼인데 규칙에 그 하위 개념이 없다. 법원의 말은 결론의 재진술이라 전제로 받지 않았다. 나머지 요건은 부분 증명했다. 시행령의 위임 한계(위헌·위법) 다툼도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s10] 원문: "2011. 10. 18." -/
  f2 : w.actDate = some 20111018
  /-- [s10] 원문: "형인 소외인에게" -/
  f3 : w.kin = some .sibling
  /-- [s10] 원문: "시간외대량매매 방식으로 매도" -/
  f4 : w.deal = .sale
  /-- [s10] 원문: "1주당 65,500원" -/
  f5 : w.price = 65500
  /-- [s10] 원문: "주권상장법인 조선내화 주식회사" -/
  f6 : w.asset = .listedShare
  /-- [s13] 원문: "양도소득" -/
  f7 : w.income = .transfer
  /-- [s90] 원문: "시가평가액인 1주당 83,396원" -/
  f8 : w.listedValuation = some 83396

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w ∧ TypeMet w := by
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f7], Or.inl ⟨.sibling, hf.f3, trivial⟩, ?_⟩
  simp only [TypeMet, hf.f1, hf.f4]
  exact ⟨83396, .listed 83396 hf.f6 hf.f8, by rw [hf.f5]; decide, Or.inr (Or.inr (by rw [hf.f5]; decide))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20111018
    kin := some .sibling
    deal := .sale
    price := 65500
    asset := .listedShare
    income := .transfer
    listedValuation := some 83396 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2016Du43411
