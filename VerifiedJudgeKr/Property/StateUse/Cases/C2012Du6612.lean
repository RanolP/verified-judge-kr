import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2015-02-26 선고 2012두6612 (사용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-02-26_2012두6612.md` (sha256 `8bed7039e93d0fbf…`).
문장 대장: `docs/stateprop72/ledger/2012두6612.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du6612

namespace I1

/-!
## 쟁점 2012두6612-1 — 보정용

법원의 결론: 용도폐지로 허가가 소멸해 사용료·점용료를 부과할 수 없다
[s13] 원문: "이 사건 처분은 그 법적 근거가 없이 이루어진 것으로서 위법하다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: permit_ends_on_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공유재산법 제22조에 근거하여 이 사건 공원부지에 대한 2006. 3. 7.부터 2009. 7. 15.까지의 사용료 16,941,323,390원을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.act = some .levyFee
  /-- [s12] 원문: "2005. 1. 5. 공원으로서의 종전의 용도가 폐지되어 일반재산이 된 사실" -/
  f2 : w.converted = some 20050105
  /-- [s12] 원문: "2006. 3. 7.부터 2009. 7. 15.까지의 사용료" -/
  f3 : w.useFrom = some 20060307

theorem holding (w : World) (hf : Findings w) : FeeWithoutPermit w := by
  exact ⟨hf.f1, 20050105, 20060307, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levyFee
    converted := some 20050105
    useFrom := some 20060307 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du6612
