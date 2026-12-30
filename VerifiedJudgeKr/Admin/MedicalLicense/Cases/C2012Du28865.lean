import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2013-09-12 선고 2012두28865 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-09-12_2012두28865.md` (sha256 `60ad5553e1e2c192…`).
문장 대장: `docs/med66/ledger/2012두28865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2012Du28865

namespace I1

/-!
## 쟁점 2012두28865-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s10] 원문: "자동차보험진료수가의 허위청구가 있는 경우에 관하여도 위 구 의료법 조항이 적용된다고 봄이 상당하고"

**미증명** (vocab_gap): 판결문은 원고가 자동차보험진료수가를 "허위청구"했다고만 하고 하지 않은 진료를 한 것으로 하여 청구했다는 내용(billedUnperformed)은 말하지 않는다. 규칙의 제7호(구 제6호)는 그 필드로만 선다. 다툰 점인 자동차보험진료수가도 이 조항의 진료비에 드는지를 담는 어휘나 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "허위청구비율을 토대로 위 부표에 따라 원고에게 7개월의 의사면허자격정지를 명한 이 사건 처분" -/
  f1 : w.ground = some .falseClaim
  /-- [s29] 원문: "원고의 허위청구가 적발된 영역에 속하는 자동차보험진료수가" -/
  f2 : w.actor = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .falseClaim
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두28865-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s30] 원문: "이 사건 처분이 현저히 부당하여 위법하다고 보기도 어렵다"

**미증명** (rule_gap): 재량권 일탈·남용은 규칙에 넣지 않았다. 부령의 처분기준은 내부 사무처리준칙이지만 기준이나 적용 결과가 현저히 부당하지 않으면 섣불리 일탈·남용으로 보지 않는다는 법리와, 허위청구비율 산정 방식도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "허위청구비율을 토대로 위 부표에 따라 원고에게 7개월의 의사면허자격정지를 명한 이 사건 처분" -/
  f1 : w.ground = some .falseClaim
  /-- [s30] 원문: "원고가 이 사건 허위청구 등과 관련하여 사기죄로 벌금 1,000만 원을 선고받은 형사판결이 확정된 점" -/
  f2 : w.sentence = some .fine

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .falseClaim
    sentence := some .fine }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2012Du28865
