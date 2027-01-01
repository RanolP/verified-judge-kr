import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-06-27 선고 96누5810 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-27_96누5810.md` (sha256 `f809bba04b4b0137…`).
문장 대장: `docs/pit96/ledger/96누5810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu5810

namespace I3

/-!
## 쟁점 96누5810-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "기준시가를 적용한 이 사건 처분은 적법하다고 판단하고 있는바, 기록과 관계 법령에 비추어 보면 원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unauth_doc
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f2 : w.lawBefore = some 4661
  /-- [s9] 원문: "구 소득세법 제60조(1978. 12. 5. 법률 제3098호로 개정된 후 1994. 12. 22. 법률 제4803호로 개정되기 전의 것, 이하 같다)" -/
  f3 : w.lawAsOf = some 3098
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f4 : w.decreeBefore = some 14083
  /-- [s18] 원문: "1990. 5. 1. 대통령령 제12994호로 개정된 소득세법시행령 부칙 제3항 소정의 산식에 의하여 취득가액을 적법하게 산정하였음에도" -/
  f5 : w.decreeAsOf = some 12994
  /-- [s18] 원문: "이 사건 토지의 양도 당시의 적용법령" -/
  f6 : w.asset = .realty
  /-- [s18] 원문: "기준시가를 적용하여 그 양도차익을 산정함에 있어서" -/
  f7 : w.assessed = .standard
  /-- [s16] 원문: "원고가 이 사건 토지의 양도에 관한 과세표준확정신고시 제출한 증빙서류" -/
  f9 : w.final ≠ .none
  /-- [s16] 원문: "그 증빙서류로 부동산매매계약서(갑 제7호증)를 제출하고 있으나, 위 계약서의 진정성립을 인정할 증거가 없고" -/
  f10 : w.saleDoc = some .unauthenticated

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  simp only [Lawful, hf.f7]
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1, hf.f2, hf.f3], by simp [LawLacks, Lacks, hf.f1, hf.f2, hf.f3], Or.inl hf.f6⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1, hf.f2, hf.f3] at h2
  exact Or.inl ⟨hS, not_filing_of_unprovable w hD (.saleDoc _ hf.f10), not_binds w hD (Or.inl (by simp [DecLacks, Lacks, hf.f1, hf.f4, hf.f5]))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    lawAsOf := some 3098
    decreeBefore := some 14083
    decreeAsOf := some 12994
    final := .actual
    saleDoc := some .unauthenticated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C96Nu5810
