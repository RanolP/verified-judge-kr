import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2005-04-29 선고 2004두2059 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-29_2004두2059.md` (sha256 `aa4497cf68a1882f…`).
문장 대장: `docs/cit93/ledger/2004두2059.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2004Du2059

namespace I1

/-!
## 쟁점 2004두2059-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s8] 원문: "원심의 위와 같은 사실인정과 판단은 수긍이 가고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 쟁점은 수수료가 해외 선주 자신의 국내 사업과 관련되는지 하나이고, 판결은 그 부정(s7)을 결론으로 말한다. 인정사실(해외 선주의 납품회사 지정, 사업장 없음 또는 선박구매와 무관한 사업장)에서 사업 관련성 부존재를 끌어내는 일반 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고 회사가 그에 따른 수수료를 해외 선주들에게 지급" -/
  f1 : w.asserted = .businessBenefit

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .businessBenefit }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2004Du2059
