import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-02-13 선고 84누560 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-13_84누560.md` (sha256 `88c73aa7b45848df…`).
문장 대장: `docs/nts39/ledger/84누560.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu560

namespace I1

/-!
## 쟁점 84누560-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "같은법시행령 제22조에 규정된 사업의 양수인이라고 볼 수 없는 것으로서 같은 취지로 판단한 원심판결은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "제1종 전기공사업면허와 그 회사소유의 법정공구 28종을 모두 포함한 47종의 공구만을 대금 27,000,000원에 양수하고 기타 사업시설이나 인적ㆍ물적권리 등을 양수한 바 없다" -/
  f1 : w.takenOnly = some [.license, .tools]

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, hf.f1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.license, .tools] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu560
