import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1987-05-26 선고 86누876 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-26_86누876.md` (sha256 `7d2ffbebc5d7d821…`).
문장 대장: `docs/vat3/ledger/86누876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu876

namespace I1

/-!
## 쟁점 86누876-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당하여 수긍이 가고"

**미증명** (rule_gap): "명성단독주택 3차 분양"이라 표방해 광고한 사실은 있으나 그것이 시행규칙 제1조 제1항의 "사업목적으로 나타내어"에 해당한다는 규칙이 없고, 법원의 판단(s15~s16)은 "나타내어 판매하였거나 2회 이상 판매하여"라는 선택적 결론이라 판단 전제로 받을 수 없다. 과세기간별 판매 횟수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 건물 5동을 판시와 같이 소외인들에게 각 매도한" -/
  f1 : w.supplier = some .subject
  /-- [s15] 원문: "이 사건 건물 5동을 신축하면서" -/
  f2 : w.realEstate = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu876
