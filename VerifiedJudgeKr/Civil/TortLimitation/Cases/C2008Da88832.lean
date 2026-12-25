import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2009-10-15 선고 2008다88832 (양수금)

원문: precedent-kr `민사/대법원/대법원_2009-10-15_2008다88832.md` (sha256 `9fdbec46519121ec…`).
문장 대장: `docs/tort766/ledger/2008다88832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2008Da88832

namespace I1

/-!
## 쟁점 2008다88832-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "그 양수채권 중 불법행위로 인한 손해배상채권에 기하여 양수금 지급을 구하는 원고의 청구" -/
  f1 : w.basis = .tort
  /-- [s16] 원문: "이 사건 소는 그로부터 3년이 지난 후 제기되었으므로" -/
  f2 : ∃ c, w.claimDate = some c ∧ 20061119 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "적어도 위와 같이 수사기관에 이 사건 갈취사실을 밝힌 시점에는 그 불법행위의 손해 및 가해자를 알았다고 보아야 하고" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 20031119
  /-- [s19] 원문: "위 시효소멸에 관한 피고의 항변이 신의성실의 원칙에 반하여 권리남용에 해당한다고 볼 만한 사정이 인정되지 않으므로" -/
  a2 : ¬ w.obstructed ∧ ¬ w.grosslyUnfair ∧ ∀ d, ¬ w.barLiftedOn d ∧ ¬ w.trustGivenOn d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ NoBarGround w := by
  refine ⟨?_, ha.a2⟩
  obtain ⟨c, hc, hlt⟩ := hf.f2
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k c hf.f1 hk hc (addYears_lt_of_le hle (by simpa [addYears] using hlt)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20070901
    knewOn := fun d => d = 20031119 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨20070901, rfl, by decide⟩⟩, ⟨⟨20031119, rfl, by decide⟩, ⟨id, id, fun _ => ⟨id, id⟩⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2008Da88832
