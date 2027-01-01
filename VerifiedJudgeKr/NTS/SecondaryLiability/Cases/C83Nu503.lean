import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1983-11-08 선고 83누503 (제2차납세의무자지정처분취소등)

원문: precedent-kr `세무/대법원/대법원_1983-11-08_83누503.md` (sha256 `b06e82cd505b30f7…`).
문장 대장: `docs/nts39/ledger/83누503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C83Nu503

namespace I1

/-!
## 쟁점 83누503-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "그밖에 기록상 원고들이 과점주주임을 인정할 자료를 찾아볼 수 없으니 원심판결에 소론과 같은 채증법칙을 위배하였거나 사실을 오인한 위법이 있다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: holding_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고들은 1,100,000,000원에 상당하는 주식을 소유하고" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "같은해 7.18 금 2,810,042,500원으로 증자하기까지 7회에 긍하여 판시와 같이 증자되어 있고 원고들은 1,100,000,000원에 상당하는 주식을 소유하고" -/
  f2 : ∃ a b r, w.holders = [{ rel := .self, bp := a }, { rel := r, bp := b }] ∧ a + b ≤ 3915

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_total w ?_)
  obtain ⟨a, b, r, hh, hle⟩ := hf.f2
  rw [hh]
  intro h
  simp [bpSum, ThresholdMet] at h
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 2000 }, { rel := .other, bp := 1914 }] }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base], ⟨2000, 1914, .other, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C83Nu503
