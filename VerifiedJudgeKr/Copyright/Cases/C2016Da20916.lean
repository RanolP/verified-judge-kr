import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2018-11-15 선고 2016다20916 (손해배상등[일시적 복제에 의한 복제권 침해가 쟁점이 된 사건(동시접속 라이선스 사건)])

원문: precedent-kr `민사/대법원/대법원_2018-11-15_2016다20916.md` (sha256 `d2e6c6114449e104…`).
문장 대장: `docs/copyright/ledger/2016다20916.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Da20916

namespace I1

/-!
## 쟁점 2016다20916-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s38] 원문: "일시적 복제권을 침해하였다는 취지로 판단한 원심의 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: licensed_count, temporary_copy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "램(RAM)에 일시적으로 복제된 상태로 남게" -/
  f1 : w.ramCopyMadeByRunning
  /-- [s26] 원문: "이용허락된 최대 동시사용자 수를 초과하는 피고 소프트웨어가 램(RAM)에 일시적으로 복제되게 된다" -/
  f2 : w.copiesExceedLicensedMaximum
  /-- [s29] 원문: "약정한 최대 수를 초과하는 일시적 복제를 허락한다는 취지의 내용은 포함하고 있지 않다" -/
  f3 : w.licenseSilentOnExcess

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "독립한 경제적 가치를 가지는 것으로 볼 수 있다" -/
  a1 : w.ramCopyHasOwnEconomicValue
  /-- [s19] 원문: "피고 다쏘 시스템 에스에이가 저작권을 가지고 있는" -/
  a2 : w.holderUndisputed
  /-- [s19] 원문: "피고 다쏘 시스템 에스에이가 저작권을 가지고 있는 카티아(CATIA) 소프트웨어" -/
  a3 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .reproduction ∧ TemporaryCopyExemptionInapplicable w := by
  exact ⟨⟨.undisputed ha.a3, .undisputed ha.a2, .temporaryRam hf.f1, .beyondCount hf.f1 hf.f2 hf.f3⟩, .independentValue ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ramCopyMadeByRunning := True
    copiesExceedLicensedMaximum := True
    licenseSilentOnExcess := True
    ramCopyHasOwnEconomicValue := True
    holderUndisputed := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2016Da20916
