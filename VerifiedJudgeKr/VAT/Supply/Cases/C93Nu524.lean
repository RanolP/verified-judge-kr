import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1993-04-27 선고 93누524 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-04-27_93누524.md` (sha256 `a6b235c78f4b70fc…`).
문장 대장: `docs/vat6/ledger/93누524.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C93Nu524

namespace I1

/-!
## 쟁점 93누524-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "부동산매매업자로서의 사업활동에 해당하는 것으로 봄이 상당"

**미증명** (rule_gap): 다툼은 임대업의 포괄 양도인지 부동산매매업자의 사업활동인지다. 1990년 2기의 취득 1회·양도 2회는 인정되지만 횟수 기준의 '사업상의 목적'만을 따로 평가한 문장이 없고, '매매업자로서의 사업활동'이라는 평가를 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "근린생활시설" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "금1,120,000,000원에 양도하고" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "부동산임대업의 사업자등록을 하고" -/
  f3 : w.business = some .rental
  /-- [s8] 원문: "위 건물을 타에 임대하여 오다가" -/
  f4 : w.usedInBusiness = some true
  /-- [s8] 원문: "각 처분하였고" -/
  f5 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f5, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .sale
    business := some .rental
    usedInBusiness := some true
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C93Nu524
