import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-06-30 선고 2009다72599 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2011-06-30_2009다72599.md` (sha256 `e4e7013e9078c369…`).
문장 대장: `docs/tort766/ledger/2009다72599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da72599

namespace I1

/-!
## 쟁점 2009다72599-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "신의성실의 원칙에 반하는 것으로서 허용될 수 없다고 할 것이다"

**미증명** (circular): 채무이행 거절이 현저히 부당하다는 다툰 판단(s20)을 그대로 받아야만 증명된다. 전제 a2는 결론 문장 안의 구절이고, 거기서 결론까지는 `DefenseBarred`의 한 갈래를 고르는 것뿐이다. 게다가 이 유형은 2012다202819 전원합의체(s83)가 채무자가 같은 처지의 다른 채권자에게는 변제하면서 이 채권자에게만 시효를 주장하는 것과 같은 정도의 사정이 있는 경우로 좁혔는데 판결문에 그런 사정이 없다. 법원이 중심으로 든 객관적 장애사유로 가려면 진실규명결정일부터 상당한 기간 안에 제소했다는 판단이나, 결정 뒤 국가가 아무 조치를 하지 않았다는 사실이 있어야 하는데 둘 다 문장이 없다. 신뢰가 부여된 날이 있다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 국군 정보국 소속 울산지구 CIC 대원들" -/
  f1 : w.debtor = .state
  /-- [s18] 원문: "원고들은 2008. 6. 17. 피고를 상대로 이 사건 손해배상청구소송을 제기하였다" -/
  f2 : w.claimDate = some 20080617
  /-- [s19] 원문: "과거사정리위원회의 이 사건에 대한 진실규명결정이 있었던 2007. 11. 27." -/
  f3 : w.truthFindingDate = some 20071127

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "2007. 11. 27.까지는 객관적으로 원고들이 권리를 행사할 수 없었다고 할 것이다" -/
  a1 : w.barLiftedOn 20071127
  /-- [s20] 원문: "소멸시효의 완성을 주장하여 그 채무이행을 거절하는 것은 현저히 부당하여" -/
  a2 : w.grosslyUnfair

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ReliefOn w 20071127 := by
  exact relief_of_truth_finding w 20071127 hf.f1 hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20080617
    truthFindingDate := some 20071127
    barLiftedOn := fun d => d = 20071127
    grosslyUnfair := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da72599
