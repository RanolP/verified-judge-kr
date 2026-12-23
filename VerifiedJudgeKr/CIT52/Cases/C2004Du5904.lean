import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-01-26 선고 2004두5904 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2004두5904.md` (sha256 `041a6b8de81c82ec…`).
문장 대장: `docs/cit52/ledger/2004두5904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du5904

namespace I1

/-!
## 쟁점 2004두5904-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m3] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고와 법인세법상 특수관계에 있는 고려시스템산업 주식회사" -/
  a1 : Related w
  /-- [s12] 원문: "필요한 자금을 사실상 무상으로 제공하기 위한 방편으로 어음에 대한 원고의 배서라는 형식을 빌린 것에 불과하여" -/
  a2 : w.form = .lending
  /-- [s12] 원문: "고려시스템산업에 대하여 필요한 자금을 사실상 무상으로 제공하기 위한 방편" -/
  a3 : Below w
  /-- [s12] 원문: "그 경제적 합리성을 인정하기 어렵다고 판단하였다" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a4⟩
  simp only [TypeMet, ha.a2]
  exact ha.a3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    price := 0
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, rfl, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2004Du5904
