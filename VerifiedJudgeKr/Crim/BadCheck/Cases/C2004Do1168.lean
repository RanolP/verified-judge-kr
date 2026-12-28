import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2004-07-22 선고 2004도1168 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2004-07-22_2004도1168.md` (sha256 `c44413f8b3d44a01…`).
문장 대장: `docs/badcheck2/ledger/2004도1168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2004Do1168

namespace I1

/-!
## 쟁점 2004도1168-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s8] 원문: "법 제4조 위반죄가 성립한다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: false_report_no_valid_presentment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s8] 원문: "같은 해 4. 2. 피고인의 예금잔액 부족을 확인하고 피고인에게 통보하자 피고인이 조신원을 찾아가서" -/
  f2 : ∃ d, w.actDate = some d ∧ 20030402 ≤ d
  /-- [s8] 원문: "피고인이 2000. 11. 4. 공소외 1에 대하여 부담하고 있는 7억 원의 채무의 지급 또는 담보를 위하여 이 사건 수표를 발행하였고" -/
  f3 : w.reporter = some .drawer
  /-- [s8] 원문: "한미은행 ○○○지점 당좌담당 행원인 공소외 3이 같은 해 4. 2. 피고인의 예금잔액 부족을 확인하고 피고인에게 통보하자 피고인이 조신원을 찾아가서" -/
  f4 : w.reportedToBank = some true
  /-- [s8] 원문: "'이 사건 수표를 수령한 사실도 이를 발행한 사실도 없다'고 허위신고를 한 이상" -/
  f5 : w.reportFalse = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "'이 사건 수표를 수령한 사실도 이를 발행한 사실도 없다'고 허위신고를 한 이상" -/
  a1 : w.knewFalse
  /-- [s8] 원문: "수표금액의 지급 또는 거래정지 처분을 면탈할 목적으로" -/
  a2 : w.evadePurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Offense w := by
  obtain ⟨d, hd, hle⟩ := hf.f2
  simp only [Offense, InForce, ActSince, hf.f1, hd]
  exact ⟨Nat.le_trans (by decide) hle, Or.inl hf.f3, hf.f4, hf.f5, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    actDate := some 20030402
    reporter := some .drawer
    reportedToBank := some true
    reportFalse := some true
    knewFalse := True
    evadePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2004Do1168
