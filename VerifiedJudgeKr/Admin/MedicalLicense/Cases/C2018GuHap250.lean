import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대전지방법원 2018-08-10 선고 2018구합250 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/대전지방법원_2018-08-10_2018구합250.md` (sha256 `6a912d79a322491a…`).
문장 대장: `docs/med66/ledger/2018구합250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2018GuHap250

namespace I1

/-!
## 쟁점 2018구합250-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s24] 원문: "이 사건 처분사유를 충분히 인정할 수 있다"

**미증명** (vocab_gap): 순환: 처분사유가 있는지가 다툰 점인데, 간호조무사의 처방전 교부가 의료행위(medicalAct)라거나 진료기록부가 거짓이라는 점은 "처분사유를 충분히 인정할 수 있다"는 결론 구절로만 나온다. 처방 내용을 누가 정했는지를 담는 필드도 없다. 원고가 시킨 자신의 행위라는 점(OwnAct)만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2017. 1. 10. 원고에게" -/
  f1 : w.dispDate = some 20170110
  /-- [s10] 원문: "의료인이 아닌 자로 하여금 의료행위를 하게 하고, 진료기록부 등을 거짓으로 작성하였다”는 이유로" -/
  f2 : w.ground = some .delegate
  /-- [s23] 원문: "2013. 2. 14.경 간호조무사인 소외 1로 하여금" -/
  f3 : w.actDate = some 20130214
  /-- [s23] 원문: "간호조무사인 소외 1로 하여금 자신이 자리를 비운 사이에 내원한 소외 2, 소외 7, 소외 8 등 3명에게 처방전을 교부하도록 하였다" -/
  f4 : w.actor = some .employee
  /-- [s23] 원문: "간호조무사인 소외 1로 하여금 자신이 자리를 비운 사이에 내원한 소외 2, 소외 7, 소외 8 등 3명에게 처방전을 교부하도록 하였다" -/
  f5 : w.ordered = some true
  /-- [s23] 원문: "간호조무사인 소외 1" -/
  f6 : w.helper = some .layperson

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inr ⟨hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20170110
    ground := some .delegate
    actDate := some 20130214
    actor := some .employee
    ordered := some true
    helper := some .layperson }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018구합250-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s28] 원문: "원고가 주장하는 사정을 감안하더라도 이 사건 처분이 재량권을 일탈·남용하여 위법하다고 볼 수는 없다"

**미증명** (rule_gap): 재량권 일탈·남용은 규칙에 넣지 않았다. 의료기관에 대한 업무정지 갈음 과징금과 의료인 개인에 대한 자격정지가 이중처벌이 아니라는 판단도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2017. 1. 10. 원고에게" -/
  f1 : w.dispDate = some 20170110
  /-- [s10] 원문: "의료인이 아닌 자로 하여금 의료행위를 하게 하고, 진료기록부 등을 거짓으로 작성하였다”는 이유로" -/
  f2 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20170110
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2018GuHap250
