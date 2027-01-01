import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-12-12 선고 89누6327 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_89누6327.md` (sha256 `1bfe41ea2b9ec8cc…`).
문장 대장: `docs/nts39/ledger/89누6327.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C89Nu6327

namespace I1

/-!
## 쟁점 89누6327-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "원고가 제2차납세의무를 부담할 사업의 양수인임을 전제로 한 이 사건 부과처분이 위법하다고 판시하였는 바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 건설면허만을 양수한 것이지" -/
  f1 : w.takenOnly = some [.license]

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, hf.f1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.license] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C89Nu6327
