import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1994-12-27 선고 94누7249 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-12-27_94누7249.md` (sha256 `3c4693cc808b16f9…`).
문장 대장: `docs/stateprop72/ledger/94누7249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C94Nu7249

namespace I1

/-!
## 쟁점 94누7249-1 — 검증용(사후 검증)

법원의 결론: 규칙이 다루지 않는 결론
[s9] 원문: "위 조례 제23조의 2의 규정을 적용하여 감액조정하여야 한다는 원고의 주장을 배척한 조치는 옳고"

**미증명** (rule_gap): 조례가 변상금에도 대부료 인상 조정을 두고 있었고, 전년도에 납부의무가 생기지 않은 첫해라서 조정하지 않는다는 결론이다. 규칙에는 조정의 요건(전년도에 납부하였거나 납부하여야 할 금액)이 없다. AdjustmentBarred는 2006. 1. 1. 뒤 부과분의 일률 배제여서 이 사건과 다른 법리다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방재정법 제87조" -/
  f1 : w.regime = .localGov
  /-- [s9] 원문: "이 사건 토지상에 무허가로 스레트브럭조 건물 1동을 축조하여" -/
  f2 : w.use = some .ownsStructure
  /-- [s9] 원문: "1991. 6. 1.경부터 계속 사용함으로써" -/
  f3 : w.useFrom = some 19910601

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    use := some .ownsStructure
    useFrom := some 19910601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu7249
