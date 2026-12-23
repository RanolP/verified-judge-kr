import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2014-06-26 선고 2012두23488 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2012두23488.md` (sha256 `fabedd1039646948…`).
문장 대장: `docs/cit52/ledger/2012두23488.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2012Du23488

namespace I1

/-!
## 쟁점 2012두23488-1 — 보정용

법원의 결론: 부인하지 않는다
[s11] 원문: "구 법인세법 시행령 제88조 제1항 제1호를 적용한 피고의 이 사건 처분이 위법하다고 하여 이를 취소한 것은 정당하다"

**미증명** (no_facts): 규칙상 1999년 이후 신주 고가인수는 특수관계자인 다른 주주에게 분여한 이익(benefitToRelated)이 없어야 ¬ Denied가 된다. 판결문은 제1호(고가매입)를 적용할 수 없다고만 했고, 제8호 나목의 이익 분여가 없었다고 말하는 구절이 없다. 법원의 결론은 '제1호를 적용한 처분이 위법'이고 이는 부분 증명(구법이 아니며, 유형에 해당하려면 이익 분여가 있어야 한다)으로만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2005. 12. 31. 법률 제7838호로 개정되기 전의 것) 제15조, 제17조, 제19조, 제20조, 제52조 제1항" -/
  f1 : w.lawBefore = some 7838
  /-- [m1] 원문: "구 법인세법 시행령(2007. 2. 28. 대통령령 제19891호로 개정되기 전의 것) 제88조 제1항 제1호" -/
  f2 : w.decreeBefore = some 19891
  /-- [s11] 원문: "주식회사 보고투자개발로부터 이 사건 신주를 시가보다 높은 액면가로 인수하였다고 하더라도" -/
  f3 : w.form = .newShare

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ OldLaw w ∧ (TypeMet w → w.benefitToRelated) := by
  refine ⟨by simp [OldLaw, hf.f1], fun ht => ?_⟩
  simp only [TypeMet, hf.f3] at ht
  rcases ht.2 with h | h
  · simp [OldLaw, hf.f1] at h
  · exact h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7838
    decreeBefore := some 19891
    form := .newShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2012Du23488
