import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2015-01-15 선고 2014도9691 (특정경제범죄가중처벌등에관한법률위반(횡령)·주식회사의외부감사에관한법률위반·증권거래법위반·공문서위조·위조공문서행사·자본시장과금융투자업에관한법률위반·근로기준법위반·공문서변조·변조공문서행사·특정범죄가중처벌등에관한법률위반(허위세금계산서교부등)·업무방해)

원문: precedent-kr `형사/대법원/대법원_2015-01-15_2014도9691.md` (sha256 `5120a641c1d31378…`).
문장 대장: `docs/wage36/ledger/2014도9691.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2014Do9691

namespace I1

/-!
## 쟁점 2014도9691-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s37] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 대법원 판결문은 원심이 '그 판시와 같은 사정을 종합하여' 임금 및 연차휴가수당 미지급으로 인한 근로기준법 위반의 점을 유죄로 인정했다는 것(s36)과 그 판단이 정당하다는 것(s37)만 적었다. 근로자성, 피고인의 사용자 지위, 퇴직(일자·경위), 지급의무, 14일 이내 미지급 어느 요건에 관해서도 인정사실이나 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[3] 근로기준법 제36조, 제109조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도9691-2 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s41] 원문: "퇴직금 미지급으로 인한 근로기준법 위반의 점이 유죄로 인정된다고 판단한 것은 정당하고"

**미증명** (no_facts): 대법원 판결문은 면책사유에 관한 법리(s39, s40)를 적고 원심이 '그 판시와 같은 이유를 들어' 퇴직금 미지급으로 인한 근로기준법 위반의 점을 유죄로 인정한 것이 정당하다고만 했다(s41). 근로자성, 사용자 지위, 퇴직, 지급의무, 14일 이내 미지급의 인정사실·판단 구절이 없고, 성의와 노력을 다하지 않았다거나 불가피한 사정이 없다는 판단을 직접 말한 구절도 없다(법리 오해가 없다는 구절뿐).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[3] 근로기준법 제36조, 제109조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2014Do9691
