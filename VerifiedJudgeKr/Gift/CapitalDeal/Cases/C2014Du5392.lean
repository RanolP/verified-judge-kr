import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-10-15 선고 2014두5392 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-15_2014두5392.md` (sha256 `2af0f35940386f70…`).
문장 대장: `docs/gift38/ledger/2014두5392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2014Du5392

namespace I1

/-!
## 쟁점 2014두5392-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s33] 원문: "위와 같은 원고의 이익에 대하여는 법 제2조 제3항 등에 의하여 증여세를 부과할 수 없다"

**미증명** (rule_gap): 상고이유 제1점은 이월결손금이 없는 법인이 증여일까지의 손익으로 결손법인인지인데, 손금·익금에서 이를 끌어내는 규칙이 없다. 상고이유 제2점(완전포괄주의의 한계)은 제1점의 결론(‘결손금이 없는 법인’)을 전제로 판단하므로, 그 결론을 판단 전제로 받는 증명은 같은 사건의 다툼을 그대로 옮기게 된다. 두 점을 쟁점으로 나눌지는 사람이 정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "법 제2조 제3항 등을 적용하여 증여세 87,840,640원" -/
  f1 : w.basis = some .general
  /-- [s32] 원문: "소외인은 2006. 2. 28. 호봉건업에 이 사건 부동산을 증여" -/
  f2 : w.assetGiftToCorp = true
  /-- [s32] 원문: "익금에 산입하여 2006 사업연도 법인세 1,567,990,230원을 신고·납부" -/
  f3 : w.corpTaxPaid = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .general
    assetGiftToCorp := true
    corpTaxPaid := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2014Du5392
