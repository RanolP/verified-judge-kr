import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2014-09-04 선고 2014도3263 (게임산업진흥에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2014-09-04_2014도3263.md` (sha256 `d02076e106bb6cb5…`).
문장 대장: `docs/confisc48/ledger/2014도3263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2014Do3263

namespace I1

/-!
## 쟁점 2014도3263-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s9] 원문: "압수 자체가 위법하게 되었다 하더라도 그것이 그에 대한 몰수의 효력에 영향을 미칠 수는 없으므로"

**미증명** (no_facts): 압수물이 누구의 것인지(OwnerOk)를 말하는 구절이 없다. 쟁점의 핵심인 "압수의 적법 여부는 몰수의 요건이 아니다"는 규칙에 그런 요건이 없다는 것으로만 나타나고 World에 압수의 적법 여부를 적는 필드가 없어 부분 증명도 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제48조 제1항" -/
  f1 : w.basis = .code48
  /-- [s8] 원문: "이 사건 공소사실이 인정된다고 판단한 것은 정당하고" -/
  f2 : w.crimeFact = some .convicted
  /-- [s9] 원문: "이 사건 1차 압수물" -/
  f3 : w.state = some .present

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 범죄행위에 제공된 물건임이 인정되는 이상" -/
  a1 : IsThing w
  /-- [s9] 원문: "이 사건 범죄행위에 제공된 물건임이 인정되는 이상" -/
  a2 : Provided w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    crimeFact := some .convicted
    state := some .present
    asset := some .tangible
    link := some .usedDuring }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl rfl, Or.inl rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2014Do3263
