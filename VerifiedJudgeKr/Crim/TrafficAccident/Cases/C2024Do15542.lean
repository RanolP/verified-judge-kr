import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2025-03-13 선고 2024도15542 (업무상과실치상[작업수행에 수반하여 건설기계를 이동시키던 중 피해자가 상해를 입은 사건])

원문: precedent-kr `형사/대법원/대법원_2025-03-13_2024도15542.md` (sha256 `54b033a58cbf153a…`).
원심: 대구지방법원 2024-09-13 선고 2023노3326, precedent-kr `형사/하급심/대구지방법원_2024-09-13_2023노3326.md` (sha256 `3a9dc5356e0c1ff2…`).
문장 대장: `docs/traffic3/ledger/2024도15542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2024Do15542

namespace I1

/-!
## 쟁점 2024도15542-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "이러한 원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: traffic_any_purpose
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인이 ‘차’인 굴착기를 운전하여 후진하다가 피해자에게 상해를 입게 한 것인 이상" -/
  f1 : w.accusedDrove = true
  /-- [s12] 원문: "피고인이 ‘차’인 굴착기를 운전하여 후진하다가 피해자에게 상해를 입게 한 것인 이상" -/
  f2 : w.whileDriving = true
  /-- [s12] 원문: "피해자로 하여금 상해를 입게 하였다는 이 사건 공소사실" -/
  f3 : w.charge = .injury
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.raised = none
  /-- [원심 대구지방법원 2024-09-13 선고 2023노3326 · a26] 원문: "이 사건 사고 당시 이 사건 굴삭기가 교통사고처리 특례법 제4조 제1항에서 정한 보험에 가입되어 있었던 사실이 인정되므로"
  상급심에서 파기·배척되지 않음: 상고이유는 작업수행 중의 굴착기 이동에 특례 규정이 적용되는지(교통사고인지)만 다투었다(s13). 원심이 인정한 보험 가입은 다투어지지 않은 채 상고가 기각됐다. -/
  f5 : ({ kind := .other } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 대구지방법원 2024-09-13 선고 2023노3326 · a26] 원문: "이 사건 사고 당시 이 사건 굴삭기가 교통사고처리 특례법 제4조 제1항에서 정한 보험에 가입되어 있었던 사실이 인정되므로"
  상급심에서 파기·배척되지 않음: 상고이유는 작업수행 중의 굴착기 이동에 특례 규정이 적용되는지(교통사고인지)만 다투었다(s13). 원심이 인정한 보험 가입은 다투어지지 않은 채 상고가 기각됐다. -/
  a1 : w.art4Policy ({ kind := .other } : Policy)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  refine Or.inr ⟨⟨⟨hf.f1, Or.inl hf.f2, Or.inl hf.f3⟩, insured_intro w _ hf.f5 rfl ha.a1⟩, ?_⟩
  simp [RaisedFail4, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policies := [{ kind := .other }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2024Do15542
