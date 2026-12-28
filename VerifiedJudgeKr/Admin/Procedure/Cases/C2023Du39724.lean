import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2023-09-21 선고 2023두39724 (텔레비전방송수신료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2023-09-21_2023두39724.md` (sha256 `859ce0ea5897516a…`).
문장 대장: `docs/admproc21/ledger/2023두39724.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2023Du39724

namespace I1

/-!
## 쟁점 2023두39724-1 — hold-out(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용된다
[s16] 원문: "국가인 원고에게도 행정절차법이 적용된다고 판단한 후, 방송법 시행령 제43조가 행정절차법 제3조 제1항의 ‘다른 법률에 특별한 규정이 있는 경우’에 해당하지 아니하고"

**미증명** (other): 순환: 방송법 시행령 제43조가 제3조 제1항의 특별한 규정이 아니라는 것(¬ w.isSpecialLaw)이 다툰 결론이어서 전제로 받지 않는다. 처분일도 판결문에 없다. 상대방이 국가라는 사정은 어휘에 없지만, 규칙의 적용 제외 목록에 없어 결론을 막지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이에 관하여 수신료를 부과한 이 사건 처분" -/
  f1 : w.act = .moneyOrder
  /-- [s23] 원문: "원고 비행단의 영내 독신자숙소 및 외래자숙소에서 보유(소지)하는 수상기는 방송법 시행령 제39조 제10호에서 정한 등록의무가 면제되는 수상기에 해당하므로, 이에 관하여 수신료를 부과한 이 사건 처분" -/
  f2 : w.person = .addressee
  /-- [s23] 원문: "수신료를 부과한" -/
  f3 : w.subject = .general
  /-- [s16] 원문: "방송법 시행령 제43조가 행정절차법 제3조 제1항의 ‘다른 법률에 특별한 규정이 있는 경우’" -/
  f4 : .specialLaw ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ ¬ ExcludedSubject w := by
  exact ⟨by simp [Disposition, hf.f1], by simp [ExcludedSubject, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    grounds := [.specialLaw] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두39724-2 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s16] 원문: "원심 판시 이 사건 처분이 행정절차법 제21조 내지 제23조를 준수하였다고 보기 어렵다고 판단하였다"

**미증명** (no_facts): 사전통지·의견제출 기회를 주지 않았다는 사실, 처분일, 예외 사유의 유무를 말하는 구절이 없다. ‘준수하였다고 보기 어렵다’는 결론만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이에 관하여 수신료를 부과한 이 사건 처분" -/
  f1 : w.act = .moneyOrder
  /-- [s23] 원문: "원고 비행단의 영내 독신자숙소 및 외래자숙소에서 보유(소지)하는 수상기는 방송법 시행령 제39조 제10호에서 정한 등록의무가 면제되는 수상기에 해당하므로, 이에 관하여 수신료를 부과한 이 사건 처분" -/
  f2 : w.person = .addressee
  /-- [s23] 원문: "수신료를 부과한" -/
  f3 : w.subject = .general

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023두39724-3 — hold-out(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어겼다
[s16] 원문: "원심 판시 이 사건 처분이 행정절차법 제21조 내지 제23조를 준수하였다고 보기 어렵다고 판단하였다"

**미증명** (no_facts): 처분서에 무엇을 적었고 무엇을 알렸는지, 처분일이 언제인지를 말하는 구절이 없다. ‘준수하였다고 보기 어렵다’는 결론만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이에 관하여 수신료를 부과한 이 사건 처분" -/
  f1 : w.act = .moneyOrder
  /-- [s23] 원문: "원고 비행단의 영내 독신자숙소 및 외래자숙소에서 보유(소지)하는 수상기는 방송법 시행령 제39조 제10호에서 정한 등록의무가 면제되는 수상기에 해당하므로, 이에 관하여 수신료를 부과한 이 사건 처분" -/
  f2 : w.person = .addressee
  /-- [s23] 원문: "수신료를 부과한" -/
  f3 : w.subject = .general

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.Procedure.Cases.C2023Du39724
