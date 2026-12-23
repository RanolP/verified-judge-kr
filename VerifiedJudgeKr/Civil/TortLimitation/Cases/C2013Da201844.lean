import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-12-12 선고 2013다201844 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-12-12_2013다201844.md` (sha256 `ea5b99bb84336d79…`).
문장 대장: `docs/tort766/ledger/2013다201844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da201844

namespace I2

/-!
## 쟁점 2013다201844-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s34] 원문: "원심이 피고의 소멸시효 항변을 신의성실의 원칙에 반하는 권리남용에 해당한다고 보아 이를 배척한 것은 결과적으로 정당하다"

이 판결이 스스로 세운 법리로 증명함: criminal_comp, reasonable_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "재심판결은 2011. 1. 27. 그대로 확정된 사실" -/
  f1 : w.acquittalFinalDate = some 20110127
  /-- [s31] 원문: "2011. 2. 15. 대구고등법원에 형사보상청구를 하여" -/
  f2 : w.compClaimDate = some 20110215
  /-- [s31] 원문: "2011. 12. 19. 형사보상결정이 확정된 사실" -/
  f3 : w.compFinalDate = some 20111219
  /-- [s31] 원문: "2012. 2. 1.에 이 사건 소를 제기한 사실" -/
  f4 : w.claimDate = some 20120201

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고 1에 대한 재심판결이 확정된 2011. 1. 27.까지는 원고들이 피고에 대해 이 사건 손해배상청구권을 행사할 것을 기대할 수 없는 객관적인 사실상의 장애가 있었다고 볼 수 있다" -/
  a1 : w.barLiftedOn 20110127

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20110127, 20120201, Or.inl ha.a1, hf.f4, ?_⟩)
  exact .criminalComp 20110215 20111219 hf.f1 hf.f2 (by decide) hf.f3 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquittalFinalDate := some 20110127
    compClaimDate := some 20110215
    compFinalDate := some 20111219
    claimDate := some 20120201
    barLiftedOn := fun d => d = 20110127 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da201844
