import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1993-07-13 선고 92누16010 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-07-13_92누16010.md` (sha256 `7967c5856772c2de…`).
문장 대장: `docs/med66/ledger/92누16010.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C92Nu16010

namespace I1

/-!
## 쟁점 92누16010-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s8] 원문: "위 취업용 건강진단서를 발급한 행위는 자신이 직접 진료하지 아니한 자들에 대하여 작성 발급한 것으로 의료법 제18조 제1항 본문에 위반되는 행위임이 명백하지만"

**미증명** (no_facts): 본문 위반은 증명된다. Breach17은 단서(48시간 안 사망, 진찰한 의사의 부득이한 사유)에 해당하지 않는다는 사실까지 요구하는데 판결문이 이를 직접 말하지 않는다. 처분이 든 호도 본문에 없어 SuspGroundMet도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 병원의 대표자로서 원고 명의의 건강진단서를 발급한 사실" -/
  f1 : w.actor = some .self
  /-- [s8] 원문: "원고 명의의 건강진단서를 발급한 사실" -/
  f2 : w.docKind = some .certificate
  /-- [s8] 원문: "취업용 건강진단을 받은 8명에 대하여 직접 진료를 하지 아니하였음에도" -/
  f3 : w.examined = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w ∧ Breach17Body w := by
  exact ⟨Or.inl hf.f1, ⟨_, hf.f2⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self
    docKind := some .certificate
    examined := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누16010-2 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s8] 원문: "그 진단서 발급이 의료법에 위반되는 행위라고 볼 수 없고"

**미증명** (no_facts): 원고가 환자를 진찰했다는 사실은 있다. 그러나 규칙에서 ¬ Breach17은 그 진찰이 전화 통화만이 아니었다는 사실(phoneOnly = some false)이나 전에 대면 진찰한 사실까지 요구하고, 판결문은 이를 따로 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "환자들에 대한 진단서는 외부의사 명의로 발급할 수 없기 때문에 그들과 협의한 후 원고 명의로 발급한 사실" -/
  f1 : w.docKind = some .certificate
  /-- [s8] 원문: "소외 2와 소외 3을 초빙하여 그들과 같이 환자들을 진료하고" -/
  f2 : w.examined = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docKind := some .certificate
    examined := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92누16010-3 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용했다
[s8] 원문: "이 사건 처분은 위반행위의 정도에 비하여 원고에게 지나치게 가혹하여 재량권의 범위를 일탈한 위법한 처분이라고 판단하였는 바, 관계증거를 기록과 대조하여 검토하여 보면 원심의 위와 같은 사실인정 및 판단은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 병원 업무가 사실상 정지되는 등의 불이익을 견준 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "취업용 건강진단을 받은 8명에 대하여 직접 진료를 하지 아니하였음에도" -/
  f1 : w.examined = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    examined := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C92Nu16010
