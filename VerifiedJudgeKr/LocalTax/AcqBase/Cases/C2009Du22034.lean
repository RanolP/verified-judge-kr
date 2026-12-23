import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2011-01-13 선고 2009두22034 (취득세및등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2009두22034.md` (sha256 `55a20f2e4a8b6018…`).
문장 대장: `docs/acq10/ledger/2009두22034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2009Du22034

namespace I1

/-!
## 쟁점 2009두22034-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s14] 원문: "원심판단 중 대리사무보수 및 신탁보수에 대한 부분은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: for_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2008. 12. 31. 법률 제9302호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 9302
  /-- [m6] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s13] 원문: "원고는 2006. 12. 14. 이 사건 건축물을 신축한 후" -/
  f3 : w.cause = some .construction
  /-- [s13] 원문: "피고가 대리사무보수, 신탁보수 및 컨설팅 용역비를 이 사건 건축물의 취득가격에 포함시켜 취득세 등을 부과한 이 사건 처분" -/
  f4 : w.costInBase = some true
  /-- [s13] 원문: "케이비부동산신탁에게 대리사무보수와 신탁보수로 합계 5억 4,600만 원을 지급하였고" -/
  f5 : w.costKind = some .serviceFee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 건축물의 건축에 관한 비용이라기보다는 그 분양에 관한 비용이라고 봄이 상당하고" -/
  a1 : w.forSale

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  exact costUnlawful_of_out w hf.f4 (Or.inr (Or.inr (Or.inr (Or.inl ha.a1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9302
    decreeBefore := some 21975
    cause := some .construction
    costInBase := some true
    costKind := some .serviceFee
    forSale := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두22034-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 컨설팅 용역이 신축에 필요불가결한 준비행위에 해당할 여지가 있다고만 하고(s16), 용역의 구체적 내용을 심리하지 않았다는 이유로 원심을 파기환송했다(s17). 컨설팅 용역비가 취득가격에 들어가는지에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2008. 12. 31. 법률 제9302호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 9302
  /-- [m6] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s13] 원문: "원고는 2006. 12. 14. 이 사건 건축물을 신축한 후" -/
  f3 : w.cause = some .construction
  /-- [s13] 원문: "피고가 대리사무보수, 신탁보수 및 컨설팅 용역비를 이 사건 건축물의 취득가격에 포함시켜 취득세 등을 부과한 이 사건 처분" -/
  f4 : w.costInBase = some true
  /-- [s13] 원문: "이 사건 컨설팅계약에 따라 더코드에게 컨설팅 용역비 3억 원을 지급한 사실" -/
  f5 : w.costKind = some .serviceFee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9302
    decreeBefore := some 21975
    cause := some .construction
    costInBase := some true
    costKind := some .serviceFee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C2009Du22034
