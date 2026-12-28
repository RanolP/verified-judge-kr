import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대전고등법원 2019-08-08 선고 2018누12136 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/대전고등법원_2019-08-08_2018누12136.md` (sha256 `79a3b92d2bd69bf9…`).
문장 대장: `docs/med66/ledger/2018누12136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2018Nu12136

namespace I1

/-!
## 쟁점 2018누12136-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s49] 원문: "2013. 2. 14. 소외 2 등 3명에게 교부된 처방전에 관한 부분은 처분사유가 적법하게 존재한다고 판단되므로"

**미증명** (vocab_gap): 순환: 원고는 간호조무사가 처방 내용을 단순 입력하고 교부했을 뿐이라 의료행위를 하게 한 것이 아니라고 다투었다. 간호조무사의 처방전 작성·교부가 의료행위(medicalAct)라는 것은 법원의 결론이고, 법원이 근거로 든 "약의 종류와 양을 특정한 사람이 간호조무사"라는 사정을 담는 필드와 거기서 의료행위를 끌어내는 규칙이 없다. 원고가 시킨 자신의 행위라는 점(OwnAct)만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "간호조무사로 하여금 원외처방전을 작성·교부하게 하여 의료인이 아닌 자로 하여금 의료행위를 하게 하였다" -/
  f1 : w.ground = some .delegate
  /-- [s39] 원문: "2013. 2. 14. 소외 2 등 3명에게 처방전을 교부한 주체가 소외 1인 사실" -/
  f2 : w.actDate = some 20130214
  /-- [s39] 원문: "처방전을 교부한 주체가 소외 1인 사실" -/
  f3 : w.actor = some .employee
  /-- [s39] 원문: "원고가 소외 1로 하여금 처방전을 교부하도록 한 사실" -/
  f4 : w.ordered = some true
  /-- [s38] 원문: "간호조무사인 소외 1" -/
  f5 : w.helper = some .layperson

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inr ⟨hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .delegate
    actDate := some 20130214
    actor := some .employee
    ordered := some true
    helper := some .layperson }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018누12136-2 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s61] 원문: "2013. 2. 21. 소외 3 등 4명에 대한 처방전 작성·교부행위 부분은 존재하지 않는 처분사유를 근거로 한 것으로 위법하므로"

**미증명** (vocab_gap): 순환: 원고가 간호조무사에게 처방전을 작성·교부하게 했는지(ordered)가 바로 다툰 점이다. 법원은 확인서를 증명자료로 삼기 어렵고 달리 증거가 없다고 했을 뿐이고, 환자 4명 가운데 2명은 누구에게서 처방전을 받았는지 확인되지 않았다고 적었다. 증명 부족을 나타내는 어휘가 없어 ordered = some false로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "간호조무사로 하여금 원외처방전을 작성·교부하게 하여 의료인이 아닌 자로 하여금 의료행위를 하게 하였다" -/
  f1 : w.ground = some .delegate
  /-- [s26] 원문: "원고가 2013. 2. 14. 및 2013. 2. 21." -/
  f2 : w.actDate = some 20130221

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .delegate
    actDate := some 20130221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018누12136-3 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s69] 원문: "그에 대한 처분의 양정도 적정하여 정당성이 인정되므로 적법하다"

**미증명** (rule_gap): 재량권 일탈·남용은 규칙에 넣지 않았다. 처분사유 일부가 인정되지 않아도 나머지 사유로 처분의 정당성이 인정되면 적법하다는 법리도 규칙에 없다. 이유는 제1심판결을 인용했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "간호조무사로 하여금 원외처방전을 작성·교부하게 하여 의료인이 아닌 자로 하여금 의료행위를 하게 하였다" -/
  f1 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2018Nu12136
