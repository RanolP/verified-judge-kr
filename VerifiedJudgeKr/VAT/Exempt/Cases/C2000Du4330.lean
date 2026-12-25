import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2002-05-17 선고 2000두4330 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-17_2000두4330.md` (sha256 `dd3801ae842b38e8…`).
문장 대장: `docs/vat26/ledger/2000두4330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2000Du4330

namespace I1

/-!
## 쟁점 2000두4330-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s8] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "고시원들은 이용자들로부터 일정기간의 대실료를 받아 책상 등의 기본적인 가구가 비치된 방을 제공하여 숙박하도록 하고" -/
  f1 : w.activity = .roomRental

theorem holding (w : World) (hf : Findings w) : ¬ AdmissionService w := by
  simp [AdmissionService, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .roomRental }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2000Du4330
