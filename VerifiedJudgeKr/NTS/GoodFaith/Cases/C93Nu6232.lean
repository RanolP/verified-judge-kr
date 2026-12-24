import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-09-24 선고 93누6232 (소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-24_93누6232.md` (sha256 `dc5fce7eda73d2ac…`).
문장 대장: `docs/nts15/ledger/93누6232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C93Nu6232

namespace I1

/-!
## 쟁점 93누6232-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s8] 원문: "위배되는 것이라고 볼 수는 없다"

**미증명** (other): [순환-B] 원천징수세액을 줄이려는 허위기장과 수입 누락(s7)이 뒤늦은 다툼과 함께 살펴졌다(s8). 뒤늦은 다툼은 법리로 배제되지만 고의의 허위기장이 심한 배신행위인지는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "스스로 그 급여액을 줄여 허위기장하고" -/
  f1 : w.betrayalGrounds = [.other, .laterContest]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "신의성실의 원칙이나 금반언의 원칙에 위배되는 것이라고 볼 수는 없다" -/
  a1 : ¬ w.severe .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.other, .laterContest] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C93Nu6232
