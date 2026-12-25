import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1984-04-24 선고 83누646 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누646.md` (sha256 `46b52fffa7149ae1…`).
문장 대장: `docs/cit93/ledger/83누646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C83Nu646

namespace I1

/-!
## 쟁점 83누646-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s12] 원문: "원심의 위 인정판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 판결은 수수료수입이 국내에서 영위하는 사업에서 발생한 소득이라는 원심의 인정판단을 그대로 수긍했을 뿐이고, 국내 사업 해당을 원자 사실에서 끌어내는 법리를 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법인세법" -/
  f1 : w.asserted = .business
  /-- [s10] 원문: "지점을 설치하고" -/
  f2 : w.hasKRPE = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .business
    hasKRPE := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C83Nu646
