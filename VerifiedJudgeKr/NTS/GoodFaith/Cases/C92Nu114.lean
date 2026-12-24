import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1992-10-13 선고 92누114 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-13_92누114.md` (sha256 `2479b959102a20ce…`).
문장 대장: `docs/nts15/ledger/92누114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C92Nu114

namespace I1

/-!
## 쟁점 92누114-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s18] 원문: "비과세관행에 위배된 것이라고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: omission_not_intent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 위와 같은 형태의 거래를 1975년경 이래 장기간 행하여 왔고 이에 대하여 피고가 별도로 문제삼은 바가 없었다고" -/
  f1 : w.practiceGrounds = [.nonTaxation, .statement]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건에서 문제된 부당행위계산부인에 관한 것이 아니고" -/
  a1 : ¬ w.showsIntent .statement

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ PracticeBreach w := by
  intro ⟨_, ⟨g, hg, h1, _, h3⟩, _⟩
  rw [hf.f1] at hg
  simp at hg
  rcases hg with rfl | rfl
  · exact h1 rfl
  · exact ha.a1 h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation, .statement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C92Nu114
