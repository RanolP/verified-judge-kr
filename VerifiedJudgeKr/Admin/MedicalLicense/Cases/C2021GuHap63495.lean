import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2022-04-14 선고 2021구합63495 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2022-04-14_2021구합63495.md` (sha256 `7749ef35c4d82110…`).
문장 대장: `docs/med66/ledger/2021구합63495.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2021GuHap63495

namespace I1

/-!
## 쟁점 2021구합63495-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s44] 원문: "원고가 소외 3에게 ‘졸피뎀’ 7정을 제공한 행위는 이 사건 시행령규정에서 말하는 ‘비도덕적 진료행위’에 해당한다고 인정할 수 있다"

**미증명** (vocab_gap): 순환: 집에서 처남에게 졸피뎀 7정을 준 것이 '진료행위'인지, '비도덕적'인지, 품위를 '심하게' 손상시켰는지가 모두 다투어졌다. 법원은 약의 위험성, 문진·처방에 해당한다는 점, 설명 없이 교부한 점을 종합해 판단했고 World에는 평가 술어 dignityHarm밖에 없어, 이를 전제로 받으면 결론을 받는 것이 된다. 원고 자신의 행위라는 요건만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2021. 2. 22. 원고에게" -/
  f1 : w.dispDate = some 20210222
  /-- [s18] 원문: "의료법 제66조 제1항 제1호 및 의료법 시행령 제32조 제1항 제2호" -/
  f2 : w.ground = some .dignity
  /-- [s44] 원문: "원고가 소외 3에게 ‘졸피뎀’ 7정을 제공한 행위" -/
  f3 : w.actor = some .self
  /-- [s14] 원문: "2018. 2. 3. 20:00경" -/
  f4 : w.actDate = some 20180203

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f4
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20210222
    ground := some .dignity
    actor := some .self
    actDate := some 20180203 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021구합63495-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s66] 원문: "이 사건 처분이 재량권을 일탈·남용하였다고 할 수 없다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정을 비교·형량하는 판단이어서 규칙이 없다. 법원은 처분기준에 맞는 자격정지 1개월이 가장 가벼운 제재이고 공익이 불이익보다 크다고 보았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2021. 2. 22. 원고에게" -/
  f1 : w.dispDate = some 20210222
  /-- [s18] 원문: "의료법 제66조 제1항 제1호 및 의료법 시행령 제32조 제1항 제2호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20210222
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021구합63495-3 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s63] 원문: "이 사건 처분에 어떠한 절차적 하자가 된다고 볼 수 없다"

**미증명** (rule_gap): 대한의사협회 중앙윤리위원회의 심의·의결(제66조의2)을 거치지 않아도 보건복지부장관이 고유의 권한으로 자격정지를 할 수 있는지는 처분 절차·권한의 쟁점이고 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2021. 2. 22. 원고에게" -/
  f1 : w.dispDate = some 20210222
  /-- [s18] 원문: "의료법 제66조 제1항 제1호 및 의료법 시행령 제32조 제1항 제2호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20210222
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2021GuHap63495
