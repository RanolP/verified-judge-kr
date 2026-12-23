import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1989-10-10 선고 89누138 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-10-10_89누138.md` (sha256 `039544655c98d58c…`).
문장 대장: `docs/lux13/ledger/89누138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C89Nu138

namespace I1

/-!
## 쟁점 89누138-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "원심의 판단은 결국 옳고 여기에 소론과 같은 위법들이 있다고 볼 수 없다"

**미증명** (no_facts): 취득일(납세의무 성립일)이 판결문에 없고 '개정되기 전의 것' 표기도 없어 적용 조문 버전을 고를 수 없다. 선고일은 쓰지 않는다. 또 법원은 단서규정에 해당한다는 원고들의 주장을 배척한 원심판단을 수긍한다고만 했을 뿐(s10), 단서의 요건(승계취득인지, 주거 이외의 용도에 공할 목적이 있었는지) 가운데 어느 것이 빠졌는지와 원심이 든 '주택취득전후의 상황'의 내용을 적지 않았다. 단서에 해당하지 않는다는 판단은 이 쟁점의 결론 자체라서 판단 전제(assessments)로 받지 않았고(순환), 그래서 부분 증명도 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주택이 위에서 본 단서규정에 해당한다는 원고들의 주장을 배척함에 있어" -/
  f1 : w.ground = .house
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawBefore = none
  /-- [s10] 원문: "원고들의 이 사건 주택취득전후의 상황" -/
  f4 : w.dwelling = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .house
    dwelling := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C89Nu138
