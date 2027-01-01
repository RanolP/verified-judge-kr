import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2002-04-12 선고 2000두5944 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-12_2000두5944.md` (sha256 `6d4c41db3294df80…`).
문장 대장: `docs/nts47/ledger/2000두5944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2000Du5944

namespace I2

/-!
## 쟁점 2000두5944-2 — 보정용

법원의 결론: 적법
[s19] 원문: "신고·납부불성실가산세의 부과처분이 위법하다는 원고의 주장을 배척한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: prelimNoDischarge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 양도소득세 신고·납부의무를 불이행한 것" -/
  f2 : w.filing = .missed
  /-- [s19] 원문: "자산양도차익예정신고를 하였음을" -/
  f3 : w.prelimFiled = some true
  /-- [s13] 원문: "이 사건 토지의 취득시점이 원고가 신고한 시점보다 소급됨에 따라 그 취득가액이 상대적으로 낮아진 관계로 양도차익이 늘어나 그 양도소득세액이 늘어나게 된 것" -/
  f4 : w.prelimShort = some true
  /-- [s21] 원문: "이 사건 양도소득세 신고·납부의무를 불이행한 것" -/
  f5 : w.payment = .short

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "그 의무의 해태를 탓할 수 없는 정당한 사유가 있는 경우에 해당한다고 할 수 없고" -/
  a1 : ¬ w.justified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UpheldEach w [.filingDefault, .unpaid] := by
  intro k hk
  simp at hk
  rcases hk with rfl | rfl
  · refine ⟨?_, fun h => ha.a1 h.1⟩
    simp [Imposable, NoReturnBreach, PrelimDischarges, hf.f2, hf.f4]
  · refine ⟨?_, fun h => ha.a1 h.1⟩
    simp [Imposable, UnpaidBreach, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filing := .missed
    prelimFiled := some true
    prelimShort := some true
    payment := .short }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2000Du5944
