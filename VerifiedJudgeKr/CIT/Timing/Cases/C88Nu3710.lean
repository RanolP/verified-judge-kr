import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1989-02-14 선고 88누3710 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누3710.md` (sha256 `f42e424dc0a0db3f…`).
문장 대장: `docs/cit40/ledger/88누3710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu3710

namespace I2

/-!
## 쟁점 88누3710-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 분양원가에 포함한 비용을 분양 면적·구좌 비율로 각 매출연도에 안분하는 수익·비용 대응(구법 제17조⑥) 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공사비 금 292,440,000원을 들여" -/
  f1 : w.item = Item.cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C88Nu3710
