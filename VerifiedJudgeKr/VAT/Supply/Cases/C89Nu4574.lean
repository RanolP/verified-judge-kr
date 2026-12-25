import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-07-24 선고 89누4574 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-24_89누4574.md` (sha256 `f9625b98485665d5…`).
문장 대장: `docs/vat6/ledger/89누4574.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C89Nu4574

namespace I1

/-!
## 쟁점 89누4574-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "이 사건 건물의 양도는 그 설시와같은 재화의 공급에 해당한다고 판단"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부동산임대업을 경영하다가" -/
  f1 : w.business = some .rental
  /-- [s8] 원문: "위 건물을 한국외환은행(화양동지점)등에 임대하는" -/
  f2 : w.usedInBusiness = some true
  /-- [s8] 원문: "지하 1층 지상 5층 건물" -/
  f3 : w.object = some .building
  /-- [s8] 원문: "위 건물을 같은 은행에 대금 633,000,000원에 양도" -/
  f4 : w.cause = some .sale
  /-- [s8] 원문: "위 건물을 같은 은행에 대금 633,000,000원에 양도" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누4574-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "사업의 양도에 해당한다고 할 수는 없다고 판단"

**미증명** (rule_gap): 다툼은 임대인 지위 일부 승계만으로 사업의 양도인지다. BusinessTransfer는 충분조건이고, 임대인 지위 외에 무엇을 넘기지 않았는지의 인정도 없어 NotBusinessTransfer를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "지하 1층 지상 5층 건물" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "위 건물을 같은 은행에 대금 633,000,000원에 양도" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "위 건물을 같은 은행에 대금 633,000,000원에 양도" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C89Nu4574
