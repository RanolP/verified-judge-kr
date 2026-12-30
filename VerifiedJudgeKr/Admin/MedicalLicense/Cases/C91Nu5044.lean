import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1991-12-10 선고 91누5044 (의사면허정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1991-12-10_91누5044.md` (sha256 `5dbe22324b6abb66…`).
문장 대장: `docs/med66/ledger/91누5044.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C91Nu5044

namespace I1

/-!
## 쟁점 91누5044-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (vocab_gap): 순환: 응급조치를 성실히 이행하지 않은 잘못이 있는지가 판단 대상이고 규칙은 이를 otherBreach로만 받는다. 이송 경위(수술 가능 여부를 확인하지 않고 전원)를 옮길 원자 어휘가 없어 법원의 결론을 전제로 받아야 한다. 처분이 든 호도 본문에 없다. 원고 자신의 행위라는 점만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 수련의 1년차 의사로서 위 경희의료원의 당직의사였으므로" -/
  f1 : w.actor = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누5044-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용했다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고 거기에 소론과 같은 심리미진으로 인한 사실오인이나 재량권의 범위에 관한 법리를 오해한 위법이 있다고 할 수 없으므로"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 미숙에서 비롯된 조치라는 점과 불이익의 크기를 견준 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 수련의 1년차 의사로서 위 경희의료원의 당직의사였으므로" -/
  f1 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C91Nu5044
