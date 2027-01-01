import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-10-28 선고 86누255 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-10-28_86누255.md` (sha256 `8d22edc88b677e4d…`).
문장 대장: `docs/nts39/ledger/86누255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu255

namespace I1

/-!
## 쟁점 86누255-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s14] 원문: "원고가 위 박정재의 사업에 관한 모든 권리와 의무를 포괄적으로 승계한 사업양도임을 전제로 피고가 원고를 위 박정재의 제2차 납세의무자로 지정하고 과세한 이 사건 부과처분은 위법하다고 판단하고 있는바, 기록과 대조하여 살펴보아도 원심의 판단은 정당하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 사업에 사용하던 영업용 재산인 시설물 일체만을 양수하였다고 봄이 상당하므로" -/
  a1 : w.takenOnly = some [.facility, .tools, .vehicle]

theorem holding (w : World) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, ha.a1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.facility, .tools, .vehicle] }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C86Nu255
