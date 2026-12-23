import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-11-26 선고 2007두5363 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2007두5363.md` (sha256 `eded83134c28f648…`).
문장 대장: `docs/cit52/ledger/2007두5363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du5363

namespace I1

/-!
## 쟁점 2007두5363-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: new_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 같다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s11] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것, 이하 같다) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s11] 원문: "이 사건 실권주 559,952주 등도 인수함으로써 소외 주식회사가 발행한 신주 전부를 인수한 사실" -/
  f3 : w.form = .newShare
  /-- [s11] 원문: "1주당 발행가액을 액면가액인 5,000원으로 하여 발행한 신주" -/
  f4 : w.price = 5000
  /-- [s11] 원문: "원고 회사 및 소외 주식회사의 대주주로서 특수관계자인 원고 2" -/
  f5 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고 회사 및 소외 주식회사의 대주주로서 특수관계자인 원고 2" -/
  a1 : Related w
  /-- [s11] 원문: "‘출자자 등으로부터 자산을 시가를 초과하여 매입한 경우’에 준하는 행위" -/
  a2 : AboveAny w
  /-- [s11] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 있다고 볼 수 없으므로" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact ⟨ha.a2, Or.inl (by simp [OldLaw, hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    price := 5000
    tiesFromTaxpayer := [.officerOrEmployee, .shareholder {}]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨{}, by simp [model, World.base]⟩⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by simp [model, World.base]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du5363
