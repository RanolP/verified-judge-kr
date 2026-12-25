import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1986-01-21 선고 85누763 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-01-21_85누763.md` (sha256 `ecb9352d7cabbea9…`).
문장 대장: `docs/vat6/ledger/85누763.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu763

namespace I1

/-!
## 쟁점 85누763-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "사업에 제공하던 재산인 대지, 건물만을 매수하였다고 봄이 상당함"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 임차인 일부 퇴거 후 자기 사용, 일부 임대 계속, 관리인 재채용, 근저당채무 미인수가 섞여 있다. 채무 미인수는 BusinessTransfer(충분조건)를 막을 뿐이고, 이 사정에서 NotBusinessTransfer를 끌어내는 조문·일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "건물과 그 대지 116.3평을 대금" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "건물과 그 대지 116.3평을 대금" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "부동산임대업에 제공하여 온" -/
  f3 : w.business = some .rental
  /-- [s8] 원문: "부동산임대업에 제공하여 온" -/
  f4 : w.usedInBusiness = some true
  /-- [s8] 원문: "소외인으로부터 그가" -/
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

end VJK.VAT.Supply.Cases.C85Nu763
