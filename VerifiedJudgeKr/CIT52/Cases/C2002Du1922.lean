import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2003-09-23 선고 2002두1922 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-23_2002두1922.md` (sha256 `5ab5c28cfc896fc3…`).
문장 대장: `docs/cit52/ledger/2002두1922.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du1922

namespace I1

/-!
## 쟁점 2002두1922-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (circular): 다툰 점은 10% 할인한 요율로 급유용역을 제공한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m4] 원문: "구 법인세법시행령 (1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s14] 원문: "주식회사 대한항공(아래에서는 '대한항공'이라 한다)에 급유용역을 제공하면서" -/
  f3 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "다른 업체에 비해 저렴한 요율을 적용하여 급유용역을 제공한 행위가 경제적 합리성을 무시한 부당행위에 해당하지 아니하고" -/
  a1 : w.rational
  /-- [s14] 원문: "특수관계 있는 자인 주식회사 대한항공" -/
  a2 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨trivial, Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2002Du1922
