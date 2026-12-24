import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-03-22 선고 2016두51511 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-22_2016두51511.md` (sha256 `43269d818dee5c6b…`).
문장 대장: `docs/cit40/ledger/2016두51511.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2016Du51511

namespace I1

/-!
## 쟁점 2016두51511-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s13] 원문: "원심의 위 판단은 위에서 본 법리를 따른 것으로 정당하다"

**미증명** (no_facts): ELW 매도일(대금청산일)과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "투자자들에게 매도함으로써" -/
  f1 : w.item = .asset

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .asset }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2016Du51511
