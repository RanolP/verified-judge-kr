import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-05-14 선고 84누279 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-05-14_84누279.md` (sha256 `b6d48050dd7088fa…`).
문장 대장: `docs/vat6/ledger/84누279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C84Nu279

namespace I1

/-!
## 쟁점 84누279-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "원심의 위 사실인정 및 판단은 정당하고"

**미증명** (rule_gap): 다툼은 일시 임대로 자가공급이 되어 뒤의 분양이 과세대상이 아닌지다. '일시적·잠정적 임대는 매매업자의 실질에 영향이 없다'는 판단을 사실에서 끌어내는 규칙이 없다. 매매업과 분양 사실만으로 Supplied를 보이면 다툼을 건너뛴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "점포 및 사무실" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "계속하여 주택신축판매업을 영위하였다는 사실" -/
  f2 : w.business = some .realEstateDealing
  /-- [s9] 원문: "이를 17개로 구분 분양판매한 사실" -/
  f3 : w.cause = some .sale
  /-- [s9] 원문: "이를 17개로 구분 분양판매한 사실" -/
  f4 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C84Nu279
