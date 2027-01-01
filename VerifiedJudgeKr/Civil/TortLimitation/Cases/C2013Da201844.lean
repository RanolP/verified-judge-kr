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

이 판결이 스스로 세운 법리로 증명함: criminal_comp, reasonable_period, retrial_bar
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "재심판결은 2011. 1. 27. 그대로 확정된 사실" -/
  f1 : w.acquittalFinalDate = some 20110127
  /-- [s31] 원문: "2011. 2. 15. 대구고등법원에 형사보상청구를 하여" -/
  f2 : w.compClaimDate = some 20110215
  /-- [s31] 원문: "2011. 12. 19. 형사보상결정이 확정된 사실" -/
  f3 : w.compFinalDate = some 20111219
  /-- [s31] 원문: "2012. 2. 1.에 이 사건 소를 제기한 사실" -/
  f4 : w.claimDate = some 20120201
  /-- [m1] 원문: "국가배상법 제2조 제1항" -/
  f5 : w.debtor ≠ .privateParty
  /-- [s31] 원문: "불법 체포·구금당한 후 구타, 각종 고문 등의 가혹행위를 당하여" -/
  f6 : w.illegalInvestigation = true
  /-- [s31] 원문: "피의사실에 대한 자백을 하고, 이를 기초로 반국가단체인 북한의 구성원과 회합하고, 그로부터 금품을 수수하였으며, 반국가단체를 찬양, 고무하여 이를 이롭게 하였다는 등의 범죄사실로 국가보안법 위반죄 등으로 공소가 제기되어" -/
  f7 : w.taintedEvidence = true
  /-- [s31] 원문: "징역 12년과 자격정지 12년을 선고받아 그 무렵 유죄판결이 확정된 사실" -/
  f8 : w.convicted = true

theorem holding (w : World) (hf : Findings w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20110127, 20120201, relief_of_ruled (.retrial hf.f5 hf.f6 hf.f7 hf.f8 hf.f1), hf.f4, ?_⟩)
  exact .criminalComp 20110215 20111219 hf.f1 hf.f2 (by decide) hf.f3 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    illegalInvestigation := true
    taintedEvidence := true
    convicted := true
    acquittalFinalDate := some 20110127
    compClaimDate := some 20110215
    compFinalDate := some 20111219
    claimDate := some 20120201 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da201844
