import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1990-03-13 선고 88누3123 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_88누3123.md` (sha256 `b46309efad077b1a…`).
문장 대장: `docs/cit19/ledger/88누3123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C88Nu3123

namespace I2

/-!
## 쟁점 88누3123-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s12] 원문: "원심의 위 인정과 판단은 이를 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: any_ground, expiry_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 확정판결에 기한 강제집행을 시도하였으나" -/
  f1 : w.executionFailed = true
  /-- [s11] 원문: "위 채무자들의 영업부진으로 이미 사업이 폐지되고" -/
  f2 : w.debtorClosed = true
  /-- [s11] 원문: "그들에게 아무런 재산이 없어 집행불능이 되었고" -/
  f3 : w.debtorNoAssets = true
  /-- [s11] 원문: "그 시효기간이 경과되어 어음법상의 소멸시효가 완성된 사실" -/
  f4 : w.billLimitationExpired = true
  /-- [s11] 원문: "1985.사업년도의 과세표준신고시" -/
  f5 : w.oldLaw = true
  /-- [s11] 원문: "1985.사업년도의 과세표준신고시 대손금으로 계상하였다가" -/
  f6 : w.writeOff = true
  /-- [s11] 원문: "1985.사업년도의 과세표준신고시 대손금으로 계상하였다가" -/
  f7 : w.claimYear = some 1985
  /-- [s11] 원문: "1985.사업년도의 말까지 수차 위 확정판결에 기한 강제집행을 시도하였으나" -/
  f8 : w.executionFailedYear = some 1985
  /-- [s11] 원문: "1985.3.11. 및 1985.10.8. 각 그 시효기간이 경과되어" -/
  f9 : w.billExpiredYear = some 1985

theorem holding (w : World) (hf : Findings w) : ExecutionLoss w ∧ BillLimitationLoss w ∧ Deductible w := by
  have hx : ¬ ExcludedAdvance w := fun h => h.2.2.2 (Or.inl hf.f5)
  have he : ExecutionLoss w := ⟨hx, hf.f6, hf.f1, hf.f2, hf.f3, 1985, hf.f8, hf.f7⟩
  exact ⟨he, ⟨hx, hf.f4, 1985, hf.f9, hf.f7⟩, .executionLoss he⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    executionFailed := true
    debtorClosed := true
    debtorNoAssets := true
    billLimitationExpired := true
    oldLaw := true
    writeOff := true
    claimYear := some 1985
    executionFailedYear := some 1985
    billExpiredYear := some 1985 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C88Nu3123
