import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-02-27 선고 2013다209831 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2014-02-27_2013다209831.md` (sha256 `5c10a4f0b16acf64…`).
문장 대장: `docs/tort766/ledger/2013다209831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da209831

namespace I1

/-!
## 쟁점 2013다209831-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s14] 원문: "원심이 피고의 소멸시효 항변을 신의성실의 원칙에 반하는 권리남용에 해당한다고 보아 이를 배척한 것은 결과적으로 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2011. 2. 24. 상고가 기각됨에 따라 무죄판결이 그대로 확정된 사실" -/
  f1 : w.acquittalFinalDate = some 20110224
  /-- [s12] 원문: "위 재심판결 확정일로부터 6개월 내인 2011. 3. 14. 서울고등법원 2011코12호로 형사보상청구를 하여" -/
  f2 : w.compClaimDate = some 20110314
  /-- [s12] 원문: "위 결정이 2011. 9. 27. 확정된 사실" -/
  f3 : w.compFinalDate = some 20110927
  /-- [s12] 원문: "2012. 2. 15.에 이 사건 소를 제기한 사실" -/
  f4 : w.claimDate = some 20120215
  /-- [m1] 원문: "국가배상법 제2조 제1항" -/
  f5 : w.debtor ≠ .privateParty
  /-- [s12] 원문: "불법 체포·구금된 후 구타, 각종 고문 등의 가혹행위를 당하여 소외 1의 피의사실에 대하여 자백을 한 사실" -/
  f6 : w.illegalInvestigation = true
  /-- [s12] 원문: "이러한 자백에 기초하여 소외 1은 1980. 10. 25. 북한지역으로 탈출하여 조선노동당에 입당한 후 다시 남한으로 잠입하고 진도군 임회면의 해안경비 상황을 북한에 보고하는 등의 간첩행위를 하였다는 등의 범죄사실로 국가보안법위반죄 등으로 공소가 제기되어" -/
  f7 : w.taintedEvidence = true
  /-- [s12] 원문: "1982. 2. 2. 서울고등법원에서 사형판결이 선고되었고, 그에 대한 상고가 1982. 5. 25. 기각되어 위 판결이 확정되었으며" -/
  f8 : w.convicted = true

theorem holding (w : World) (hf : Findings w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20110224, 20120215, relief_of_ruled (.retrial hf.f5 hf.f6 hf.f7 hf.f8 hf.f1), hf.f4, ?_⟩)
  exact .criminalComp 20110314 20110927 hf.f1 hf.f2 (by decide) hf.f3 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    illegalInvestigation := true
    taintedEvidence := true
    convicted := true
    acquittalFinalDate := some 20110224
    compClaimDate := some 20110314
    compFinalDate := some 20110927
    claimDate := some 20120215 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da209831
