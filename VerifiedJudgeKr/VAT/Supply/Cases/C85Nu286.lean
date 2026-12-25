import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-09-24 선고 85누286 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-24_85누286.md` (sha256 `37a55026d6c7f677…`).
문장 대장: `docs/vat6/ledger/85누286.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu286

namespace I1

/-!
## 쟁점 85누286-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s12] 원문: "재화의 공급에 해당하지 아니한다고 할 것이다"

**미증명** (rule_gap): 다툼은 임가공업체가 다른 업체 원사로 대체·충당한 거래가 소비대차·교환인지, 가공을 위한 인도·반환인지다. 대체 거래를 '가공 인도'(materialsToProcessor)로 적으면 다툼이 된 판단이 원인 값에 숨고, 대체 충당의 성격을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "아크릴원사" -/
  f1 : w.object = some .movable
  /-- [s12] 원문: "섬유제품의 제조판매를 그 영업목적으로 하는 원고회사" -/
  f2 : w.business = some .manufacture

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    business := some .manufacture }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu286
