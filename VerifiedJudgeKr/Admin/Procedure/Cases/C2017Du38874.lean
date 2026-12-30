import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-07-11 선고 2017두38874 (사증발급거부처분취소(재외동포에 대한 입국금지결정이 있는 경우에 행정청이 그에 구속되어 아무런 재량을 행사하지 않고 사증발급 거부처분을 한 것이 적법한지가 문제된 사건))

원문: precedent-kr `일반행정/대법원/대법원_2019-07-11_2017두38874.md` (sha256 `6a8d86c879a72914…`).
문장 대장: `docs/admproc21/ledger/2017두38874.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2017Du38874

namespace I1

/-!
## 쟁점 2017두38874-1 — hold-out(사후 검증)

법원의 결론: 문서 방식(제24조) 절차를 어겼다
[s74] 원문: "피고의 사증발급 거부처분에는 행정절차법 제24조 제1항을 위반한 하자가 있다"

**미증명** (other): 순환: 외국인의 출입국 분야라서 적용이 제외되는지(제9호: 성질상 곤란·불필요, 준하는 절차)와 신속히 처리할 필요가 있거나 경미한 사안인지가 바로 이 판결에서 다툰 점이다. 결론에는 ¬ w.unfit, ¬ w.equivalent, ¬ w.isSwift가 필요한데 모두 s70-s76의 결론 자체여서 받지 않았다. 문서도 전자문서도 아닌 방법으로 한 처분이라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "사증발급이 불허되었다" -/
  f1 : w.act = .refusal
  /-- [s12] 원문: "원고는 2015. 8. 27. 피고에게 재외동포(F-4) 체류자격의 사증발급을 신청하였다" -/
  f2 : w.person = .addressee
  /-- [s12] 원문: "재외동포(F-4) 체류자격의 사증발급을 신청" -/
  f3 : w.subject = .foreigner
  /-- [s72] 원문: "피고는 2015. 9. 2. 원고의 아버지에게 전화로 처분 결과를 통보" -/
  f4 : w.dispDate = 20150902
  /-- [s72] 원문: "전화로 처분 결과를 통보하고 그 무렵 여권과 사증발급 신청서를 반환하였을 뿐" -/
  f5 : w.medium = .oral

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Disposition w ∧ w.medium ≠ .paper ∧ w.medium ≠ .electronic := by
  simp [Disposition, hf.f1, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    subject := .foreigner
    dispDate := 20150902
    medium := .oral }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2017Du38874
