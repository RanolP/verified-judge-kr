import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-11-28 선고 89누4956 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-28_89누4956.md` (sha256 `445a2b037fe5987f…`).
문장 대장: `docs/nts39/ledger/89누4956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C89Nu4956

namespace I1

/-!
## 쟁점 89누4956-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "원고를 소외회사의 과점주주로 보고 한 이 사건 부과처분은 위법하다고 판시하고 있는 바, 기록에 비추어 살펴보면 원심의 위와 같은사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 형식상 소외회사의 주주로 주주명부에 등재되어 있을뿐" -/
  f1 : w.role = .shareholder
  /-- [s15] 원문: "원고는 형식상 소외회사의 주주로 주주명부에 등재되어 있을뿐" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고는 형식상 소외회사의 주주로 등재되었을 뿐 그 인수주식에 대한 주금납입을 한바 없고" -/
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

end VJK.NTS.SecondaryLiability.Cases.C89Nu4956
