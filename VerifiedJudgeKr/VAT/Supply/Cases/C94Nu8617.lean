import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1994-10-21 선고 94누8617 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-21_94누8617.md` (sha256 `2f0f7709bc7edb68…`).
문장 대장: `docs/vat6/ledger/94누8617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C94Nu8617

namespace I1

/-!
## 쟁점 94누8617-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "부동산매매업을 영위한 것으로 인정한 조치는"

**미증명** (no_facts): 판결은 '판시 수차례의 부동산매매행위'라고만 하고 목적물, 과세기간별 취득·판매 횟수, 거래 내용을 적지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 94누8617-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "사업의 양도에 해당하지 아니한다고 판시"

**미증명** (rule_gap): 임대 건물의 양도를 사업양도가 아니라고 하는 법리는 '부동산매매업자의 사업활동의 일환'을 요건으로 한다. 과세기간별 횟수와 사업 목적의 인정 문장이 없어 DealerByCount를 만족시킬 수 없고, '매매사업활동의 일환'을 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "판시 제5건물을 신축한 후" -/
  f1 : w.object = some .building
  /-- [s11] 원문: "일시 임대하여 오다가 양도한" -/
  f2 : w.cause = some .transfer
  /-- [s11] 원문: "부동산임대업 사업자등록을 하고" -/
  f3 : w.business = some .rental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    business := some .rental }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C94Nu8617
