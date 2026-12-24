import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2007-09-20 선고 2005두9415 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-20_2005두9415.md` (sha256 `9cbdcc7861c0cdb7…`).
문장 대장: `docs/cit28/ledger/2005두9415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2005Du9415

namespace I1

/-!
## 쟁점 2005두9415-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s10] 원문: "업무와 관련 없이 가지급금을 지급한 것에 해당한다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 가지급금 요건(특수관계·대여 실질·업무무관)을 법원의 결론 문장에서 그대로 전제로 받아야 성립한다(순환). 업무관련성을 거래 경위에서 끌어내는 규칙과 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "후순위사채를 매입하고" -/
  f1 : w.pay = .securities

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "특수관계자인 삼성증권 주식회사" -/
  a1 : w.related
  /-- [s10] 원문: "유동성위기를 모면하게 하거나 재무구조를 개선하고 시장의 지위를 강화하기 위한 자금의 대여" -/
  a2 : w.loanSubstance
  /-- [s10] 원문: "자금의 대여로서 업무와 관련 없이" -/
  a3 : ¬ w.businessRelated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .securities
    related := True
    loanSubstance := True
    businessRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2005Du9415
