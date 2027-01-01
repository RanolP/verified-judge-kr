import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1993-02-23 선고 92누18412 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-02-23_92누18412.md` (sha256 `bb76bfd546d31ba6…`).
문장 대장: `docs/stateprop72/ledger/92누18412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C92Nu18412

namespace I1

/-!
## 쟁점 92누18412-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s9] 원문: "원고에 대하여는 위 지방재정법 제87조 제1항의 규정은 그 적용이 없다고 보는 것이 옳다 하겠다"

**미증명** (vocab_gap): 순환: 점유를 정당화할 법적 지위가 있는지가 바로 다툰 점이어서 otherJustified를 판단 전제로 받을 수 없다. 바탕 사실(지방자치단체가 판 땅을 매수인·전득자에게서 사서 적법한 매수인으로 점유를 시작했고, 시가 이전등기도 매매대금 정산도 하지 않았다)을 옮길 Ground 생성자가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 지방재정법 제87조 제1항" -/
  f1 : w.regime = .localGov
  /-- [s9] 원문: "적법한 매수인으로서 이를 점유하기 시작하였으나" -/
  f2 : w.use = some .direct
  /-- [s9] 원문: "피고가 원고에 대하여 이 사건 변상금부과처분을 하였다" -/
  f3 : w.act = some .levySurcharge

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    use := some .direct
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C92Nu18412
