import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2004-12-10 선고 2003두8814 (주민세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2004-12-10_2003두8814.md` (sha256 `bcb6d070105a932c…`).
문장 대장: `docs/nts22/ledger/2003두8814.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2003Du8814

namespace I1

/-!
## 쟁점 2003두8814-1 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s15] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: reorg_cause, statutory_due, unfiled_extinguished, withheld_accrues_on_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "근로소득세할 또는 이자소득세할 주민세는 원천징수의무자인 주식회사 세모" -/
  f1 : w.tax = some .withholding
  /-- [s14] 원문: "그 소득금액 또는 수입금액을 지급한 때인 1995.에서 1997. 사이" -/
  f2 : w.paidBy = some 19971231
  /-- [s14] 원문: "1998. 2. 18.자 정리절차개시" -/
  f3 : w.reorgStartedOn = some 19980218
  /-- [s14] 원문: "법원에 이를 신고하지 아니하였으므로" -/
  f4 : w.claimReported = some false
  /-- [s14] 원문: "같은 해 9. 15.의 회사정리계획 인가결정" -/
  f5 : w.planApprovedOn = some 19990915
  /-- [s21] 원문: "실권 소멸되었다고 주장하는 것이 신의성실의 원칙에 반한다고 할 수는 없다" -/
  f6 : w.goodFaithRaised = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.unawareRaised = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "실권 소멸되었다고 주장하는 것이 신의성실의 원칙에 반한다고 할 수는 없다" -/
  a1 : ¬ w.extinctionPleaBarred

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ClaimExtinguished w := by
  exact ⟨PrePetitionClaim.withheld 19971231 19980218 hf.f1 hf.f2 hf.f3 (by decide) (by decide),
    hf.f4, Or.inl ⟨19990915, hf.f5⟩, fun _ => ha.a1, fun h => by simp [hf.f7] at h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .withholding
    paidBy := some 19971231
    reorgStartedOn := some 19980218
    claimReported := some false
    planApprovedOn := some 19990915
    goodFaithRaised := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2003Du8814
