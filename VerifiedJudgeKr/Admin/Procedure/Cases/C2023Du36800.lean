import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2024-07-18 선고 2023두36800 (보험료부과처분취소[동성 동반자에 대한 국민건강보험 피부양자 인정 여부가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2024-07-18_2023두36800.md` (sha256 `f3294ae4188ee564…`).
문장 대장: `docs/admproc21/ledger/2023두36800.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2023Du36800

namespace I1

/-!
## 쟁점 2023두36800-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s24] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 행정처분의 절차적 하자 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 사전통지·의견청취의 예외 사유나 적용 제외 사유가 들어졌는지에 관한 구절이 없다(원심의 이유는 "그 판시와 같은 이유"로만 소개된다). 의견제출 쪽은 청문도 하지 않았다는 구절이 없어 OpinionLacking도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "건강보험료 등 합계 115,560원을 납입할 것을 고지하였다" -/
  f1 : w.act = .moneyOrder
  /-- [s21] 원문: "피고는 2020. 11. 23. 원고에게" -/
  f2 : w.person = .addressee
  /-- [s21] 원문: "건강보험 지역가입자였음을 전제로 8개월(2020. 3.~2020. 10.)분의 건강보험료" -/
  f3 : w.subject = .general
  /-- [s21] 원문: "피고는 2020. 11. 23. 원고에게" -/
  f4 : w.dispDate = 20201123
  /-- [s23] 원문: "사전통지를 하거나 의견 제출의 기회를 주어야 함에도 이를 하지 않은" -/
  f5 : w.noticed = false
  /-- [s23] 원문: "사전통지를 하거나 의견 제출의 기회를 주어야 함에도 이를 하지 않은" -/
  f6 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : 19980101 ≤ w.dispDate ∧ ¬ ExcludedSubject w ∧ NoticeLacking w := by
  refine ⟨by simp [hf.f4], by simp [ExcludedSubject, hf.f3], by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩
  intro h
  simp [NoticeDone, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    dispDate := 20201123 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2023Du36800
