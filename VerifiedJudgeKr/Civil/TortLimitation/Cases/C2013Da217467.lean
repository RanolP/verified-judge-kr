import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-05-29 선고 2013다217467 (손해배상(국)·손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2014-05-29_2013다217467_217474.md` (sha256 `da156998201706de…`).
문장 대장: `docs/tort766/ledger/2013다217467.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da217467

namespace I3

/-!
## 쟁점 2013다217467-3 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s57] 원문: "원심의 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s56] 원문: "2009. 11. 3. 망 소외 4를 희생자로 확인하는 진실규명결정이 이루어진 사실" -/
  f1 : w.truthFindingDate = some 20091103
  /-- [s56] 원문: "피고가 피해회복을 위한 입법 등 아무런 적극적 조치를 취하지 아니하자" -/
  f2 : w.debtor = .state
  /-- [s56] 원문: "2012. 7. 26. 또는 2012. 9. 10. 피고를 상대로 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : w.claimDate = some 20120726 ∨ w.claimDate = some 20120910

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "진실규명결정 이후 피고가 피해회복을 위한 입법 등 아무런 적극적 조치를 취하지 아니하자" -/
  a1 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  have hr := relief_of_truth_finding w _ hf.f2 hf.f1
  rcases hf.f3 with h | h
  · exact Or.inr (Or.inr ⟨20091103, 20120726, hr, h, .special ha.a1 (by decide)⟩)
  · exact Or.inr (Or.inr ⟨20091103, 20120910, hr, h, .special ha.a1 (by decide)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20091103
    claimDate := some 20120726
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, Or.inl rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2013Da217467
