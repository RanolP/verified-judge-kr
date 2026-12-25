import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1982-12-14 선고 82누339 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-14_82누339.md` (sha256 `d9908bf73aebd82a…`).
문장 대장: `docs/cit67/ledger/82누339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C82Nu339

namespace I1

/-!
## 쟁점 82누339-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s11] 원문: "원심의 전권사항을 이유없이 비난하는데 귀착되는 것으로서 이유없는 것"

**미증명** (rule_gap): 다툼은 대표자 인정상여가 소득세법상 과세할 소득인지다. 규칙에 소득세 과세대상 층이 없다. 사외유출된 금액의 내역과 원고의 등기 지위도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 판시 대표자에 대한 인정상여금을 과세소득에 포함시킨 것" -/
  f1 : w.disposed = some .bonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposed := some .bonus }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C82Nu339
