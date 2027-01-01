import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-01-16 선고 2013다205341 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2014-01-16_2013다205341.md` (sha256 `b21a83332923961f…`).
문장 대장: `docs/tort766/ledger/2013다205341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da205341

namespace I1

/-!
## 쟁점 2013다205341-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s29] 원문: "원심이 피고의 소멸시효항변을 신의성실의 원칙에 반하는 권리남용에 해당한다고 보아 이를 배척한 것은 결과적으로 정당하다"

이 판결이 스스로 세운 법리로 증명함: criminal_comp
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "대법원이 2011. 4. 14. 검사의 상고를 기각하여 같은 날 위 재심판결이 확정된 사실" -/
  f1 : w.acquittalFinalDate = some 20110414
  /-- [s26] 원문: "2011. 4. 27. 서울고등법원에 형사보상청구를 하여" -/
  f2 : w.compClaimDate = some 20110427
  /-- [s26] 원문: "그 무렵 형사보상결정이 확정된 사실, ⑤ 원고들은 형사보상결정 확정일로부터 6개월 내인 2012. 2. 23.에 이 사건 소를 제기한 사실" -/
  f3 : ∃ f, w.compFinalDate = some f ∧ 20120223 ≤ addMonths f 6
  /-- [s26] 원문: "2012. 2. 23.에 이 사건 소를 제기한 사실" -/
  f4 : w.claimDate = some 20120223
  /-- [s26] 원문: "피고 소속인 국군보안사령부" -/
  f5 : w.debtor = .state
  /-- [s26] 원문: "불법 체포·구금당한 후 구타, 각종 고문 등의 가혹행위를 당하여" -/
  f6 : w.illegalInvestigation = true
  /-- [s26] 원문: "피의사실에 대한 허위 자백을 하고, 이를 기초로 ‘반국가단체인 조총련의 관련자 기무라에 포섭되어 1982년부터 1984년까지 북한의 지령과 공작금을 받고 일본과 한국에서 간첩활동을 하였다.’는 등의 범죄사실로 국가보안법위반(간첩 등)으로 공소가 제기되어" -/
  f7 : w.taintedEvidence = true
  /-- [s26] 원문: "1986. 7. 22. 서울고등법원에서 징역 7년과 자격정지 7년을 선고받았으며, 그 무렵 그 판결이 확정된 사실" -/
  f8 : w.convicted = true

theorem holding (w : World) (hf : Findings w) : DefenseBarred w := by
  obtain ⟨f, hf3, hle⟩ := hf.f3
  refine Or.inr (Or.inr ⟨20110414, 20120223, relief_of_ruled (.retrial (by simp [hf.f5]) hf.f6 hf.f7 hf.f8 hf.f1), hf.f4, ?_⟩)
  exact .criminalComp 20110427 f hf.f1 hf.f2 (by decide) hf3 hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    illegalInvestigation := true
    taintedEvidence := true
    convicted := true
    acquittalFinalDate := some 20110414
    compClaimDate := some 20110427
    compFinalDate := some 20111018
    claimDate := some 20120223 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨20111018, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da205341
