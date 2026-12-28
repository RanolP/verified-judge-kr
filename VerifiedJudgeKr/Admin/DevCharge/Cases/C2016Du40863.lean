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

**미증명** (rule_conflict): 규칙의 Deductible은 기부채납을 마쳤고 인가 조건에 따른 것이면 공제한다고 하므로 이 사실들(f1~f3)에서 법원과 반대인 공제가 나온다. 구 시행령 제12조 제1항 제6호 괄호 규정(분양 등 처분가격에 시설 가액이 포함된 사업은 처분가격을 종료시점지가로 산정하는 경우에만 공제)이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 도시계획시설은「국토의 계획 및 이용에 관한 법률」제99조, 제65조에 따라 피고에게 무상으로 귀속되었다(이하 위 도시계획시설을 ‘이 사건 기부채납시설’이라 한다)" -/
  f1 : w.costKind = some .donation
  /-- [s11] 원문: "그 사업을 완료하였으며, 위 도시계획시설은「국토의 계획 및 이용에 관한 법률」제99조, 제65조에 따라 피고에게 무상으로 귀속되었다" -/
  f2 : w.spent = some true
  /-- [s11] 원문: "원고는 이 사건 사업의 사업계획승인 조건에 따라" -/
  f3 : w.byLawOrCondition = some true
  /-- [s9] 원문: "2008. 5. 16. 피고로부터 울산 북구 (주소 1 생략) 외 16필지 합계 34,054㎡에 430세대 규모의 아파트를 신축하는 내용의 주택건설사업계획승인을 받았고" -/
  f4 : w.permitDate = some 20080516

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costKind := some .donation
    spent := some true
    byLawOrCondition := some true
    permitDate := some 20080516 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2016Du40863
