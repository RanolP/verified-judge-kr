import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2015-11-12 선고 2014두5903 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-11-12_2014두5903.md` (sha256 `85faaaca439bff32…`).
문장 대장: `docs/stateprop72/ledger/2014두5903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2014Du5903

namespace I1

/-!
## 쟁점 2014두5903-1 — 검증용(사후 검증)

법원의 결론: 용도폐지로 허가가 소멸해 사용료·점용료를 부과할 수 없다
[s17] 원문: "이 사건 점용료 부과 처분은 그 법적 근거 없이 이루어진 것으로서 위법하다 할 것인바"

이 판결이 스스로 세운 법리로 증명함: permit_ends_on_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "점용료 19,481,039,510원(부가가치세 10% 포함)을 부과하였다가" -/
  f1 : w.act = some .levyFee
  /-- [s15] 원문: "2005. 1. 5. 도로로서의 종전의 용도가 폐지되어 일반재산이 된 사실" -/
  f2 : w.converted = some 20050105
  /-- [s15] 원문: "2007. 5. 1.부터 2009. 6. 30.까지의 점용료" -/
  f3 : w.useFrom = some 20070501

theorem holding (w : World) (hf : Findings w) : FeeWithoutPermit w := by
  exact ⟨hf.f1, 20050105, 20070501, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levyFee
    converted := some 20050105
    useFrom := some 20070501 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2014Du5903
