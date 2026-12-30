import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2000-04-07 선고 98두11779 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-04-07_98두11779.md` (sha256 `5e4bd88d39405abe…`).
문장 대장: `docs/med66/ledger/98두11779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C98Du11779

namespace I1

/-!
## 쟁점 98두11779-1 — 보정용

법원의 결론: 재량권을 일탈·남용하지 않았다
[s9] 원문: "피고가 이 사건 처분으로 달성하고자 하는 공익목적이 원고들이 이로 인하여 입게 될 불이익보다 결코 가볍다 할 수는 없다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 무면허 의료행위의 위법성과 환자의 사망 등을 견준 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고 1은 1996. 7. 18. 위 병원의 방사선사인 원고 2에게 지시하여" -/
  f1 : w.actDate = some 19960718
  /-- [s7] 원문: "원고 1에 대하여 의료법 제53조 제1항 제4호, 제25조 제1항 본문" -/
  f2 : w.ground = some .delegate
  /-- [s7] 원문: "원고 1은 1996. 7. 18. 위 병원의 방사선사인 원고 2에게 지시하여" -/
  f3 : w.actor = some .self
  /-- [s9] 원문: "방사선사인 원고 2에게 지시하여" -/
  f4 : w.ordered = some true
  /-- [s9] 원문: "방사선사인 원고 2에게 지시하여" -/
  f5 : w.helper = some .technician

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 19960718
    ground := some .delegate
    actor := some .self
    ordered := some true
    helper := some .technician }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C98Du11779
