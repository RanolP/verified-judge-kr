import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-09-08 선고 2009다66969 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-09-08_2009다66969.md` (sha256 `6c07a4d563cae75f…`).
문장 대장: `docs/tort766/ledger/2009다66969.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da66969

namespace I1

/-!
## 쟁점 2009다66969-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "신의칙에 반하는 것으로서 허용될 수 없다고 할 것이다"

**미증명** (circular): 채무이행 거절이 현저히 부당하다는 다툰 판단(s32)을 그대로 받아야만 증명된다. 전제 a2는 결론 문장 안의 구절이고, 거기서 결론까지는 `DefenseBarred`의 한 갈래를 고르는 것뿐이다. 게다가 이 유형은 2012다202819 전원합의체(s83)가 채무자가 같은 처지의 다른 채권자에게는 변제하면서 이 채권자에게만 시효를 주장하는 것과 같은 정도의 사정이 있는 경우로 좁혔는데 판결문에 그런 사정이 없다. 법원이 중심으로 든 객관적 장애사유로 가려면 진실규명결정일부터 상당한 기간 안에 제소했다는 판단이나, 결정 뒤 국가가 아무 조치를 하지 않았다는 사실이 있어야 하는데 둘 다 문장이 없다. 신뢰가 부여된 날이 있다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고는 공비 토벌을 위하여 육군 제2사단을 창설한 다음" -/
  f1 : w.debtor = .state
  /-- [s9] 원문: "이 사건 소가 2008. 7. 10. 제기된 사실은 기록상 명백하므로" -/
  f2 : w.claimDate = some 20080710
  /-- [s31] 원문: "과거사정리위원회의 이 사건에 대한 진실규명결정이 있었던 2007. 6. 26." -/
  f3 : w.truthFindingDate = some 20070626

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "2007. 6. 26.까지는 객관적으로 원고들이 권리를 행사할 수 없는 장애사유가 있었다고 봄이 상당하다" -/
  a1 : w.barLiftedOn 20070626
  /-- [s32] 원문: "소멸시효완성의 항변을 하여 그 채무이행을 거절하는 것은 현저히 부당하여" -/
  a2 : w.grosslyUnfair

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ReliefOn w 20070626 := by
  exact relief_of_truth_finding w 20070626 hf.f1 hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20080710
    truthFindingDate := some 20070626
    barLiftedOn := fun d => d = 20070626
    grosslyUnfair := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다66969-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s37] 원문: "원심의 위와 같은 판단은 앞서 본 법리 및 기록에 비추어 살펴보면 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "피고의 행위로 인하여 원고들이 정신적 고통을 입었다고 하더라도 원고들의 손해배상청구권은" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "이 사건 소가 2008. 7. 10. 제기된 사실은 기록상 명백하므로" -/
  f2 : w.claimDate = some 20080710

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "모두 문경학살 사건 직후나 1960년 무렵에 이루어졌으므로" -/
  a1 : ∃ t, w.tortOn t ∧ t ≤ 19611231

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨t, ht, hle⟩ := ha.a1
  exact lapsed_of_long w (long_lapsed_of_ten w t 20080710 hf.f1 ht hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20080710
    tortOn := fun d => d = 19600101 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19600101, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2009Da66969
