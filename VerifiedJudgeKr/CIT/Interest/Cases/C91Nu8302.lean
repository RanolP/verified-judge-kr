import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-11-10 선고 91누8302 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-11-10_91누8302.md` (sha256 `0a6b26d61143c748…`).
문장 대장: `docs/cit28/ledger/91누8302.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C91Nu8302

namespace I1

/-!
## 쟁점 91누8302-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s16] 원문: "이러한 채권들은 모두 업무와 관련없이 지급한 가지급금에 해당된다"

**미증명** (no_facts): 조선견직이 특수관계 있는 자라는 인정·판단 구절이 없다(s7은 "계열회사"라고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조선견직의 운영자금 등을 수시로 대여" -/
  f1 : w.pay = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고의 목적사업 내지 영업내용에 비추어 볼 때 이러한 채권들은 모두 업무와 관련없이" -/
  a1 : ¬ w.businessRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LendingLike w ∧ ¬ w.businessRelated := by
  exact ⟨by simp [LendingLike, hf.f1], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .lending
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누8302-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s16] 원문: "이러한 채권들은 모두 업무와 관련없이 지급한 가지급금에 해당된다"

**미증명** (no_facts): 조선견직이 특수관계 있는 자라는 인정·판단 구절이 없다(s7은 "계열회사"라고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "제3자에 대한 채무를 대위변제하기에 이른 사실" -/
  f1 : w.pay = .paidForAnother

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고의 목적사업 내지 영업내용에 비추어 볼 때 이러한 채권들은 모두 업무와 관련없이" -/
  a1 : ¬ w.businessRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LendingLike w ∧ ¬ w.businessRelated := by
  exact ⟨by simp [LendingLike, hf.f1], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .paidForAnother
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C91Nu8302
