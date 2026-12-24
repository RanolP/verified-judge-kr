import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-02-27 선고 89누7283 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_89누7283.md` (sha256 `e7ddc3bbf5cc59e5…`).
문장 대장: `docs/vat6/ledger/89누7283.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C89Nu7283

namespace I1

/-!
## 쟁점 89누7283-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "사업자적 지위에서 한 재화의 공급이라고 보아야 할 것"

**미증명** (rule_gap): 다툼은 해산결의 뒤의 점포 매도가 폐업 전 사업자의 공급인지다. Supplied는 폐업 여부를 보지 않아 그것만 증명하면 다툼을 지나치고, 해산결의만으로는 폐업이 아니라는 판단에서 폐업일을 정하는 규칙(시행규칙 제6조①)이 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "점포 327개를 신축하여" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "그 입주상인들에게 매도한 사실" -/
  f2 : w.cause = some .sale
  /-- [s10] 원문: "그 입주상인들에게 매도한 사실" -/
  f3 : w.actor = some .supplier
  /-- [s10] 원문: "원고 회사가 임대하고 있던 위 점포" -/
  f4 : w.usedInBusiness = some true
  /-- [s10] 원문: "점포임대차 및 매매업을 주된 사업목적" -/
  f5 : w.business = some .realEstateDealing

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .sale
    actor := some .supplier
    usedInBusiness := some true
    business := some .realEstateDealing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C89Nu7283
