import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2021-02-04 선고 2016두40863 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-02-04_2016두40863.md` (sha256 `65ade35240eb2421…`).
문장 대장: `docs/devcharge5/ledger/2016두40863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2016Du40863

namespace I1

/-!
## 쟁점 2016두40863-1 — 검증용(사후 검증)

법원의 결론: 개발비용으로 공제하지 않는다
[s48] 원문: "이 사건 기부채납시설 가액은 이 사건 괄호 규정에 의하여 개발이익을 산정할 때 종료시점지가에서 공제하여야 하는 개발비용에 해당하지 않으므로"

**미증명** (rule_gap): 순환: 분양가격에 기부채납시설 가액이 모두 들어 있는지가 다툰 점이다(원심은 일부가 빠졌다고 보았다). 이례적인 사정이 없다는 평가(s46)를 전제로 받아야 결론이 나오므로, 그 평가를 조건으로 한 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 도시계획시설은「국토의 계획 및 이용에 관한 법률」제99조, 제65조에 따라 피고에게 무상으로 귀속되었다(이하 위 도시계획시설을 ‘이 사건 기부채납시설’이라 한다)" -/
  f1 : w.costKind = some .donation
  /-- [s11] 원문: "그 사업을 완료하였으며, 위 도시계획시설은「국토의 계획 및 이용에 관한 법률」제99조, 제65조에 따라 피고에게 무상으로 귀속되었다" -/
  f2 : w.spent = some true
  /-- [s11] 원문: "원고는 이 사건 사업의 사업계획승인 조건에 따라" -/
  f3 : w.byLawOrCondition = some true
  /-- [s9] 원문: "2008. 5. 16. 피고로부터 울산 북구 (주소 1 생략) 외 16필지 합계 34,054㎡에 430세대 규모의 아파트를 신축하는 내용의 주택건설사업계획승인을 받았고" -/
  f4 : w.permitDate = some 20080516
  /-- [s12] 원문: "피고는 2011. 6. 15. 이러한 분양가격으로 원고의 입주자모집 승인을 하였다" -/
  f5 : w.approvedSalePrice = some true
  /-- [s10] 원문: "개별공시지가를 기준으로 종료시점지가 및 개시시점지가를 산정한 후" -/
  f6 : w.valuedBySalePrice = some false
  /-- [s9] 원문: "2013. 11. 25. 사용검사를 받은" -/
  f7 : w.projectEnd = some 20131125
  /-- [s10] 원문: "2014. 1. 14. 법률 제12245호로 개정되기 전의 것" -/
  f8 : w.oldActApplied = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.notPassedOn → ¬ Deductible w := by
  intro h1
  simp [Deductible, OldAct, hf.f1, hf.f2, hf.f3, hf.f5, hf.f6, hf.f7, hf.f8, h1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costKind := some .donation
    spent := some true
    byLawOrCondition := some true
    permitDate := some 20080516
    approvedSalePrice := some true
    valuedBySalePrice := some false
    projectEnd := some 20131125
    oldActApplied := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2016Du40863
