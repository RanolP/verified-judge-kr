import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2006-10-13 선고 2006도3302 (사행행위등규제및처벌특례법위반)

원문: precedent-kr `형사/대법원/대법원_2006-10-13_2006도3302.md` (sha256 `91874fc8bfe24c38…`).
문장 대장: `docs/confisc48/ledger/2006도3302.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2006Do3302

namespace I1

/-!
## 쟁점 2006도3302-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s9] 원문: "형법 제48조 제1항 제1호 또는 제2호의 규정에 의하여 몰수의 대상이 된다고 봄이 상당하다고 할 것이고"

**미증명** (no_facts): 쟁점은 압수된 현금 전부가 범죄행위에 제공하려 했거나 범행으로 취득한 물건인가라는 사실 다툼이다. 원심은 아니라고 보았고 이 법원은 환전에 쓰려고 준비한 돈 가운데 남은 것이라는 증언을 들어 전부 해당한다고 판단했다(s9). 그 판단 문장에서 prepared나 acquired를 받으면 순환이다. 현금이 누구 소유인지 말하는 구절도 없다. 또 형법 제48조로 하는 몰수에는 ¬ SpecialExcludes(특별법이 그 재산을 달리 정하지 않았다)도 있어야 하는데, 특별법과의 관계를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "형법 제48조 제1항 제1호 또는 제2호의 규정에 의하여 몰수의 대상이 된다" -/
  f1 : w.basis = .code48
  /-- [s7] 원문: "위 환전소 내에서 압수된 이 사건 현금" -/
  f2 : w.asset = some .tangible
  /-- [s7] 원문: "이 사건 공소사실을 유죄로 인정하면서도" -/
  f3 : w.crimeFact = some .convicted
  /-- [s7] 원문: "피고인이 운영하는 위 환전소 내에서 압수된 이 사건 현금" -/
  f4 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    crimeFact := some .convicted
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2006Do3302
