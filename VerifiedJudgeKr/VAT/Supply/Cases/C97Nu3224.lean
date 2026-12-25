import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1998-03-27 선고 97누3224 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-27_97누3224.md` (sha256 `93fa91bc9f109ac3…`).
문장 대장: `docs/vat6/ledger/97누3224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu3224

namespace I1

/-!
## 쟁점 97누3224-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "원심의 위 판단은 위와 같은 법리에 비추어 정당하다고 수긍이 가고"

**미증명** (no_facts): 동일성 유지(`identityKept`, 다툼이 된 요건이라 순환 표시)를 받아도 거래일이 남는다. 현물출자한 날은 판결문에 없다. 다만 원심 선고(1997. 1. 23.) 전이라는 것은 알 수 있어 1999년 이후에 걸리는 단서 요건은 적용될 수 없다. 원심 선고일을 거래일 상한으로 옮길지는 사람이 정할 일이라 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 임야와 그 지상 건물, 구축물, 기계장치" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "현물출자하여 소외 회사를 설립" -/
  f2 : w.cause = some .inKind
  /-- [s9] 원문: "원고의 종전 사업과 동일한 골재채취판매업을 영위" -/
  f3 : w.transfereeSameBusiness = some true
  /-- [s9] 원문: "현물출자대상에서 제외한 쇄석" -/
  f4 : w.excluded = some [.stock]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "사업의 동일성이 유지되면서 경영주체만이 승계된 경우에 해당" -/
  a1 : w.identityKept

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .inKind
    transfereeSameBusiness := some true
    excluded := some [.stock]
    identityKept := True }

theorem consistent : Findings model ∧ Assessments model := by
  constructor <;> (try constructor) <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu3224
