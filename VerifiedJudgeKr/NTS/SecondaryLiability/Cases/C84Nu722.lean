import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-11-12 선고 84누722 (제2차납세의무자지정 및 국세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-12_84누722.md` (sha256 `77f52eb4d0c8221d…`).
문장 대장: `docs/nts39/ledger/84누722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu722

namespace I1

/-!
## 쟁점 84누722-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s11] 원문: "원고는 위 회사의 주주라고 볼 수는 없다할 것임에도 피고가 원고를 위 회사의 과점주주에 해당한다는 전제 아래에서 그에 대하여 한 이 사건 처분은 위법임을 면할 수 없다고 판시하고 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 증자시에 신주 600주를 인수한 양 주주명부에 등재한 것" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "원고가 증자시에 신주 600주를 인수한 양 주주명부에 등재한 것" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 증자시에 신주 600주를 인수한 양 주주명부에 등재한 것에 불과하고 원고가 그 주금을 납입하거나 주주총회에 참석하는 등 그 경영에 실질적으로 참가한 바 없다고 인정" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu722
