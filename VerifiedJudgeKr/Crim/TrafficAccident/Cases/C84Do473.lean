import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1986-09-23 선고 84도473 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1986-09-23_84도473.md` (sha256 `c10c0d311361029d…`).
문장 대장: `docs/traffic3/ledger/84도473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do473

namespace I1

/-!
## 쟁점 84도473-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s12] 원문: "원심이 위와 같은 전제에서 피고인에 대하여 교통사고처리특례법위반죄를 적용 처단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사법경찰관 사무취급이 작성한 피해자 박정식에 대한 제1차 진술조서의 기재에 의하면, 피의자의 처벌여부에 대한 의견란에 "원치 않습니다"라고 기재되어 있고" -/
  f1 : w.waivers = [({ who := .victim, stage := .beforeIndictment } : Waiver)]
  /-- [s11] 원문: "약 4개월간의 치료를 요하는 다발성 늑골골절상등 중상을 입은 피해자의 상해정도" -/
  f2 : w.charge = .injury
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.raised = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그와 같은 기재만으로는 피고인에 대하여 처벌을 원하지 아니한 피해자의 명시한 의사가 있었다고 할 수 없다" -/
  a1 : ¬ w.explicit ({ who := .victim, stage := .beforeIndictment } : Waiver)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Consented w := by
  intro ⟨v, hv, hs, he, hw⟩
  rw [hf.f1] at hv
  simp at hv
  subst hv
  exact ha.a1 he

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .victim, stage := .beforeIndictment }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do473
