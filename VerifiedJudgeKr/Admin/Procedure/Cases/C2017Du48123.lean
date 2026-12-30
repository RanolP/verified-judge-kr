import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2018-06-28 선고 2017두48123 (공사중지명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-06-28_2017두48123.md` (sha256 `d220560b5932a46e…`).
문장 대장: `docs/admproc21/ledger/2017두48123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2017Du48123

namespace I1

/-!
## 쟁점 2017두48123-1 — hold-out(사후 검증)

법원의 결론: 사전통지(제21조) 절차를 어겼다
[s47] 원문: "원심의 이와 같은 판단은 정당하고"

**미증명** (other): 순환: 2015. 10. 30. 19:00에 통지하고 2015. 11. 2. 15:00까지 의견을 내게 한 것이 상당한 기간인지가 다툰 점이다. 2020. 6. 11. 전에는 10일 기준이 없어 규칙은 w.noticeFlaw를 받아야 하는데, 이것이 곧 원심과 대법원의 결론이라 받지 않았다. 예외 사유가 없다는 구절도 공사중지명령에 관해서는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고에게 공사중지명령" -/
  f1 : w.act = .command
  /-- [s24] 원문: "원고에게 공사중지명령" -/
  f2 : w.person = .addressee
  /-- [s24] 원문: "이 사건 용도변경을 위한 공사가 진행 중이던 2015. 11. 2.경 원고가 교통영향분석·개선대책을 수립·제출하지 아니하였다는 등의 이유로" -/
  f3 : w.subject = .general
  /-- [s24] 원문: "2015. 11. 2.경" -/
  f4 : 20151001 ≤ w.dispDate ∧ w.dispDate ≤ 20151231
  /-- [s44] 원문: "사전통지서를 송달하면서" -/
  f5 : w.noticed = true
  /-- [s44] 원문: "2015. 10. 30.(금) 19:00경 사전통지서를 송달" -/
  f6 : w.noticeDate = 20151030
  /-- [s44] 원문: "2015. 11. 2.(월) 15:00까지 의견을 제출하도록 한 사실" -/
  f7 : w.opinionDue = 20151102

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20151102
    noticed := true
    noticeDate := 20151030
    opinionDue := 20151102 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두48123-2 — hold-out(사후 검증)

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어겼다
[s47] 원문: "원심의 이와 같은 판단은 정당하고"

**미증명** (other): 순환: 원심은 제21조 제4항 제1호·제3호에 따라 청문을 하지 않을 수 있는 경우가 아니라고 판단했고 대법원은 절차적 위법을 다툰 상고이유에 답하며 이를 수긍했다. 이 예외가 다툰 점인지 덧붙인 말인지 분명하지 않아 w.grounds = []로도 ¬ w.isUrgent, ¬ w.natureUseless로도 받지 않았다. 청문 의무와 그 불이행까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "용도변경허가취소처분" -/
  f1 : w.act = .licenseRevocation
  /-- [s45] 원문: "원고에게 이 사건 용도변경 허가 취소처분에 관한 사전통지를 하면서" -/
  f2 : w.person = .addressee
  /-- [s18] 원문: "“문화 및 집회시설(예식장), 제2종 근린생활시설(일반음식점)”로 변경" -/
  f3 : w.subject = .general
  /-- [s45] 원문: "2016. 2. 2. 이 사건 용도변경 허가 취소처분을 한 사실" -/
  f4 : w.dispDate = 20160202
  /-- [s45] 원문: "건축법에 정해진 청문" -/
  f5 : w.hearingByLaw = true
  /-- [s45] 원문: "별도의 청문절차를 거치지 아니하고" -/
  f6 : w.hearingHeld = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ (Covered w ∨ HearingByOther w) ∧ HearingLacking w := by
  refine ⟨by simp [Disposition, hf.f1], Or.inr (Or.inl hf.f5), Or.inl hf.f2, Or.inl (Or.inl hf.f5), ?_⟩
  intro h
  simp [HearingDone, hf.f6] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 20160202
    hearingByLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2017Du48123
