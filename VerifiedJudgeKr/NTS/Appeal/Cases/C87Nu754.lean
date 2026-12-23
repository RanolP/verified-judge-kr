import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1987-11-24 선고 87누754 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-24_87누754.md` (sha256 `8062fe1e0ac0a8ae…`).
문장 대장: `docs/nts55/ledger/87누754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C87Nu754

namespace I1

/-!
## 쟁점 87누754-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s15] 원문: "이 사건 소는 부적법한 소라 하여 이를 각하하였음은 정당하고"

이 판결이 스스로 세운 법리로 증명함: deemed_dismissal, late_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건에 있어 심사청구에 대한 국세청장의 기각결정" -/
  f1 : w.tax = .national
  /-- [s15] 원문: "원고의 이 사건 심사청구는" -/
  f2 : (w.claim .review).made = true
  /-- [s15] 원문: "이의신청기각 간주일로부터" -/
  f3 : (w.claim .objection).made = true
  /-- [s13] 원문: "이 사건에 있어 심사청구에 대한 국세청장의 기각결정" -/
  f4 : ∃ d, (w.claim .review).decided = some d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고의 이 사건 심사청구는 이의신청기각 간주일로부터 법정의 심사청구기간 60일을 도과하여 제기된 것이고" -/
  a1 : ∃ b f, (w.claim .review).filed = some f ∧ DeemedAt w .objection f b ∧ ¬ ClaimWithin w b f

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  obtain ⟨b, f, hfl, hd, hn⟩ := ha.a1
  exact unlawful_of_notExhausted w (notExhausted_of_late w .review hf.f1 hf.f2
    ⟨b, f, hfl, .deemed .objection b (by simp [prev, hf.f3]) hd, hn⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .objection => { made := true, filed := some 19860102, correction := some 0 }
      | .review => { made := true, filed := some 19860501, decided := some 19860601 }
      | _ => {} }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, rfl⟩⟩, ⟨⟨19860201, 19860501, rfl, ⟨by decide, 19860102, 0, rfl, rfl, by decide, Or.inl rfl⟩, ?_⟩⟩⟩
  show ¬ (onTime 20060428 true [] 19860201 (taxDays 19860201 19860501) 19860501 = true)
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C87Nu754
