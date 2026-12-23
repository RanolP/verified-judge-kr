import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2026-02-12 선고 2024도14708 (근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2026-02-12_2024도14708.md` (sha256 `c70255c6d5dc6349…`).
문장 대장: `docs/wage36/ledger/2024도14708.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2024Do14708

namespace I1

/-!
## 쟁점 2024도14708-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s50] 원문: "공소외 1 등의 근로자성에 대한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 공소외 1 등이 근로자에 '해당한다고 볼 소지가 크다'고만 하고 심리 미진으로 파기환송했다. 근로자성을 확정하지 않았고, 환송 후 원심이 퇴직금 지급의무에 관하여 다툴 만한 상당한 이유가 있는지와 고의를 더 심리하라고 했다(s51). 퇴직·퇴직금·14일 이내 미지급은 공소사실 요지(s11)에만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법 제2조 제1호, 제9조 제1항" -/
  f1 : w.charge = .rba

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2024Do14708
