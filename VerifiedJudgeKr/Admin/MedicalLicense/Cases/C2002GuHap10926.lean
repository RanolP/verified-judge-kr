import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2002-12-04 선고 2002구합10926 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2002-12-04_2002구합10926.md` (sha256 `a4ad94fb6a4f912e…`).
문장 대장: `docs/med66/ledger/2002구합10926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2002GuHap10926

namespace I1

/-!
## 쟁점 2002구합10926-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s91] 원문: "'학문적으로 인정되지 아니하는 진료행위'에 해당한다고 할 것이다"

**미증명** (vocab_gap): 순환: 봉독주사가 학문적으로 인정되지 않는 진료행위인지가 다투어졌고, 이를 받는 술어는 dignityHarm뿐이다. 임상시험 진행 중, 식약청 허가 없음, 임상시험계획 승인 없음 같은 밑사실을 담을 원자 필드가 없다. 처분일과 투여일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "의료법 제53조 제1항 제1호" -/
  f1 : w.ground = some .dignity
  /-- [s80] 원문: "원고가 관절염환자들을 상대로 봉독주사액을 투여하는 치료행위를 하게 된 경위" -/
  f2 : w.actor = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .dignity
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002구합10926-2 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s97] 원문: "공적 견해를 표명한 것이라고 할 수는 없는 것이므로"

**미증명** (rule_gap): 신뢰보호원칙(공적 견해표명 등의 요건)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "의료법 제53조 제1항 제1호" -/
  f1 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2002GuHap10926
