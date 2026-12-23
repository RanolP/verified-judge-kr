import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2002-06-28 선고 2000다22249 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2002-06-28_2000다22249.md` (sha256 `8697e9e602035d58…`).
문장 대장: `docs/tort766/ledger/2000다22249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2000Da22249

namespace I1

/-!
## 쟁점 2000다22249-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s12] 원문: "원고의 손해배상청구권의 소멸시효가 완성하였다는 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에 대한 구속영장 발부 전의 구금이 불법행위에 해당하는 것임을 현실적으로 인식하였다고 봄이 상당한바, 원고가 그로부터 3년이 도과한 후 이 사건 소를 제기하였으므로, 원고의 위 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "피고 1이 원고를 긴급구속한 1992. 4. 22.부터 법원으로부터 구속영장을 발부받아 집행한 1992. 4. 23.까지 사이의 원고에 대한 구금은 불법구금이지만, 원고는 그 무렵 위 피고의 원고에 대한 구속영장 발부 전의 구금이 불법행위에 해당하는 것임을 현실적으로 인식하였다고 봄이 상당한바, 원고가 그로부터 3년이 도과한 후 이 사건 소를 제기하였으므로" -/
  f2 : ∃ c, w.claimDate = some c ∧ addYears 19920422 3 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고는 긴급구속을 당한 그 때 자신이 범죄사실 및 구속이유를 고지받지 못하였다는 점과, 변호인에게 전화하는 것을 거절당함으로써 변호인의 조력을 받을 권리를 침해받았다는 것을 알았다고 보아야 할 것이므로, 원고의 손해배상청구권의 소멸시효는 그 때부터 진행된다고 할 것이고" -/
  a1 : w.knewOn 19920422

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨c, hc, hlt⟩ := hf.f2
  exact lapsed_of_short w (short_lapsed_intro w 19920422 c hf.f1 ha.a1 hc hlt)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19960101
    knewOn := fun d => d = 19920422 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19960101, rfl, by decide⟩⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2000Da22249
