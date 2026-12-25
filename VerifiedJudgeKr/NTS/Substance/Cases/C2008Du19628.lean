import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2010-10-28 선고 2008두19628 (배당소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-10-28_2008두19628.md` (sha256 `fc14f30f54466bd5…`).
문장 대장: `docs/nts14/ledger/2008두19628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2008Du19628

namespace I1

/-!
## 쟁점 2008두19628-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s14] 원문: "원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 거래가 주식 양도인지 소각(자본 환급)인지가 다툼이다. 판결은 "거래 전체과정을 실질적으로 파악"하라고만 하고, 인정한 경위 사실에서 소각 목적을 끌어내는 규칙은 없다. 그 목적 판단은 결론 자체라 받지 않는다. 퇴직·매매·감자결의 시점 같은 경위 사실은 어휘에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식에 관하여 명의개서절차를 이행하여 준" -/
  f1 : .behind ∈ w.titled
  /-- [s13] 원문: "망인이나 그의 상속인들이 전혀 관여하지 아니한" -/
  f2 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.behind],
    managed := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2008Du19628
