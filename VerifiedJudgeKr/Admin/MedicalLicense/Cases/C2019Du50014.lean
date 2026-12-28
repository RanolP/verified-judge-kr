import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2020-01-09 선고 2019두50014 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-01-09_2019두50014.md` (sha256 `d486ba475bbc83f0…`).
문장 대장: `docs/med66/ledger/2019두50014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2019Du50014

namespace I1

/-!
## 쟁점 2019두50014-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 없다
[s26] 원문: "구 의료법 제27조 제1항이 금지하는 무면허의료행위에 해당한다고 볼 수는 없다"

**미증명** (vocab_gap): 순환: 간호조무사의 처방전 작성·교부가 무면허 의료행위(medicalAct)인지가 다툰 점이다. 법원은 처방전 내용을 간호조무사가 아니라 의사인 원고가 결정했다는 데서 부정했는데, 처방 내용을 누가 정했는지를 담는 필드와 "의사가 내용을 정해 작성·교부를 지시했으면 간호조무사의 작성·교부는 무면허 의료행위가 아니다"는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고는 2017. 1. 10. 원고에 대하여" -/
  f1 : w.dispDate = some 20170110
  /-- [s11] 원문: "의료인이 아닌 간호조무사 소외 1로 하여금 의료행위를 하게 한 것이어서 구 의료법 제27조 제1항 위반에 해당한다’ 등의 처분사유를 들어" -/
  f2 : w.ground = some .delegate
  /-- [s9] 원문: "원고가 2013. 2. 14." -/
  f3 : w.actDate = some 20130214
  /-- [s9] 원문: "그에 따라 소외 1은 처방전을 발행하였다" -/
  f4 : w.actor = some .employee
  /-- [s9] 원문: "간호조무사 소외 1에게 지시하여" -/
  f5 : w.ordered = some true
  /-- [s9] 원문: "간호조무사 소외 1에게" -/
  f6 : w.helper = some .layperson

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

end VJK.Admin.MedicalLicense.Cases.C2019Du50014
