import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2019-10-31 선고 2018도9012 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2019-10-31_2018도9012.md` (sha256 `028c9c58209b2ff0…`).
문장 대장: `docs/wage36/ledger/2018도9012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2018Do9012

namespace I1

/-!
## 쟁점 2018도9012-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s17] 원문: "이러한 원심의 판단에는 근로기준법 제44조의2의 해석에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고"

**미증명** (rule_gap): 쟁점은 건설업의 직상 수급인이 근로기준법 제44조의2에 따라 하수급인이 사용한 근로자의 임금을 연대하여 지급할 책임을 지는지(귀책사유나 하도급 대금 지급 여부와 관계없이)이다. 규칙(Rules.lean)은 제44조·제44조의2의 연대책임을 옮기지 않았고, Employer w는 직상 수급인을 담지 못한다. 대법원은 이 법리만 밝히고 무죄 판결을 파기환송했을 뿐 요건 충족을 스스로 인정하지 않았다. 하도급, 근로자들의 퇴직, 14일 이내 미지급은 공소사실 요지(s8·s9)에만 있고, s16의 도급금액 지급 사실은 원심 인정을 소개한 것으로 규칙의 어느 요건에도 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[2] 근로기준법 제36조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2018Do9012
