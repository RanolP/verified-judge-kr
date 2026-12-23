import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2002-08-27 선고 2002두2581 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-08-27_2002두2581.md` (sha256 `01c1058d9e6a6867…`).
문장 대장: `docs/cit52/ledger/2002두2581.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du2581

namespace I1

/-!
## 쟁점 2002두2581-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s8] 원문: "'출자자 등으로부터 자산을 시가를 초과하여 매입한 경우'에 해당하는 행위로서 부당행위계산 부인의 대상이 된다고 판단하였다"

**미증명** (no_facts): 경제적 합리성이 없다(¬ w.rational)는 판단을 말하는 구절이 판결문에 없다. 법원은 주식처분손실 보전 목적이라는 사실과 고가매입 해당만 적고 곧바로 부인 대상이라고 했다. 특수관계도 '자회사', '특수관계자'라는 말뿐이고 출자비율이 없어 판단을 전제로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s8] 원문: "해운대개발의 매수가격으로 이 사건 주식을 다시 매수한 것" -/
  f3 : w.form = .purchase

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계자인 해운대개발" -/
  a1 : Related w
  /-- [s8] 원문: "'출자자 등으로부터 자산을 시가를 초과하여 매입한 경우'에 해당하는 행위" -/
  a2 : Above w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    price := 2
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2002Du2581
