import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-12-13 선고 2016두55421 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2016두55421.md` (sha256 `b7e9b4114da2a0fb…`).
문장 대장: `docs/nts81/ledger/2016두55421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2016Du55421

namespace I1

/-!
## 쟁점 2016두55421-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s19] 원문: "이 사건 재조사에 기한 이 사건 처분은 이 사건 재조사로 얻은 과세자료를 근거로 삼았는지 또는 이를 배제하고서도 가능한지를 따질 것도 없이 위법하다"

**미증명** (other): 다툼(재조사로 얻은 자료를 근거로 삼지 않았어도 위법한지)은 규칙 ReauditDefect에 옮겼다. 그러나 2014년 현장 확인이 세무조사라는 점과 예외 사유가 없다는 점은 결론 문장(s19)에만 있어, 전제로 받으면 결론 문장을 요건으로 쪼개는 것이 된다. 종전 조사와 세목·과세기간이 겹친다는 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고에 대하여 세무조사를 하였고" -/
  f1 : w.priorCollected = some true
  /-- [s16] 원문: "원고에 대하여 세무조사를 하였고" -/
  f2 : w.priorFormalAudit = true
  /-- [s18] 원문: "원고에 대하여 2012년 귀속 양도소득세 161,811,470원(가산세 포함)을 부과하는 이 사건 처분" -/
  f3 : w.dispTax = .income
  /-- [s16] 원문: "이 사건 공사비에 한하여 필요경비로 인정하는 것으로 세무조사를 종결하였다" -/
  f4 : (Tax.income, 2012) ∈ w.priorScope
  /-- [s18] 원문: "이 사건 공사가 실제로 이루어지지 않았다고 보아 이 사건 공사비를 부인하였다" -/
  f5 : (Tax.income, 2012) ∈ w.laterScope

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PriorAudit w ∧ SameScope w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨2012, by rw [hf.f3]; exact hf.f4, by rw [hf.f3]; exact hf.f5⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .income
    priorCollected := some true
    priorFormalAudit := true
    priorScope := [(.income, 2012)]
    laterScope := [(.income, 2012)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2016Du55421
