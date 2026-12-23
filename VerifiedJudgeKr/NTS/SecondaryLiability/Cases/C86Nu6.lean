import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-03-11 선고 86누6 (제2차납세의무자지정취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-11_86누6.md` (sha256 `f929a886c63196e8…`).
문장 대장: `docs/nts39/ledger/86누6.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu6

namespace I1

/-!
## 쟁점 86누6-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고가 위 소외 회사의 과점주주였음을 전제로 한 이 사건 처분은 위법하다고 판시하였는바, 기록에 의하여 살펴보면 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 처남인 원고를 주주명부상의 형식상 주주로 등재하고" -/
  f1 : w.role = .shareholder
  /-- [s8] 원문: "그 처남인 원고를 주주명부상의 형식상 주주로 등재하고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고를 주주명부상의 형식상 주주로 등재하고, 회사등기부에 이사인양 등재하였으나 원고는 다른 직종에 근무할 뿐 위 소외 회사의 주주 또는 이사로서의 권한을 행사하거나 회사경영에 참여한 바 없는 사실" -/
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

end VJK.NTS.SecondaryLiability.Cases.C86Nu6
