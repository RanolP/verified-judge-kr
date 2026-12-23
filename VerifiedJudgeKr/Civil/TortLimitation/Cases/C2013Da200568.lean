import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-08-22 선고 2013다200568 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-08-22_2013다200568.md` (sha256 `9e7a48cfcb43c097…`).
문장 대장: `docs/tort766/ledger/2013다200568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da200568

namespace I1

/-!
## 쟁점 2013다200568-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "이에 대한 피고의 소멸시효 항변은 신의성실의 원칙에 반하는 권리남용에 해당하여 허용될 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고 산하 정리위원회가 2008. 11. 25. 망인들을 광주 민간인 희생사건의 희생자로 확인 또는 추정하는 진실규명결정을 한 사실" -/
  f1 : w.truthFindingDate = some 20081125
  /-- [s18] 원문: "피고 산하 정리위원회" -/
  f2 : w.debtor = .state
  /-- [s18] 원문: "2011. 11. 21. 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : w.claimDate = some 20111121

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "피고가 입법을 통하여 망인들의 명예회복과 피해보상 등을 위한 적절한 조치를 취하리라고 기대할 만한 사정이 있었다고 할 것임에도 피고가 아무런 적극적 조치를 취하지 아니하자" -/
  a1 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20081125, 20111121, relief_of_truth_finding w _ hf.f2 hf.f1, hf.f3, ?_⟩)
  exact .special ha.a1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20081125
    claimDate := some 20111121
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다200568-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s20] 원문: "이에 대한 피고의 소멸시효 항변은 신의성실의 원칙에 반하는 권리남용에 해당한다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고 산하 정리위원회가 2008. 11. 25. 망인들을 광주 민간인 희생사건의 희생자로 확인 또는 추정하는 진실규명결정을 한 사실" -/
  f1 : w.truthFindingDate = some 20081125
  /-- [s18] 원문: "피고 산하 정리위원회" -/
  f2 : w.debtor = .state
  /-- [s18] 원문: "2012. 6. 13자 또는 2012. 7. 16.자로 청구취지 및 청구원인 변경신청서를 제출함으로써 비로소 이를 청구에 포함시킨 사실" -/
  f3 : w.claimDate = some 20120613 ∨ w.claimDate = some 20120716

theorem holding (w : World) (hf : Findings w) : LateAfterRelief w := by
  rcases hf.f3 with h | h
  · exact ⟨20081125, 20120613, relief_of_truth_finding w _ hf.f2 hf.f1, h, by decide⟩
  · exact ⟨20081125, 20120716, relief_of_truth_finding w _ hf.f2 hf.f1, h, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20081125
    claimDate := some 20120613 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da200568
