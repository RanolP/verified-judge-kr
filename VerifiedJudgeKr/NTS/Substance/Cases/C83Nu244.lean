import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1983-12-27 선고 83누244 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-27_83누244.md` (sha256 `238088114d0a640f…`).
문장 대장: `docs/nts14/ledger/83누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C83Nu244

namespace I1

/-!
## 쟁점 83누244-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s12] 원문: "원심의 그와 같은 조치는 정당하고"

**미증명** (rule_gap): 4인 공동명의 토지의 사업이 원고 단독사업인지가 다툼이다. 나머지의 사업수행 능력 없음·원고의 자금 조달에서 "단독 사업"을 정하는 일반 법리가 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "금 25,000,000원을 차용하여" -/
  f1 : .holder ∈ w.funded
  /-- [s12] 원문: "1978. 2. 9" -/
  f2 : w.date = some 19780209

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.holder],
    date := some 19780209 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C83Nu244
