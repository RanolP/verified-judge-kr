import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1993-12-10 선고 93누12503 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-10_93누12503.md` (sha256 `646d8538555a9252…`).
문장 대장: `docs/vat6/ledger/93누12503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C93Nu12503

namespace I1

/-!
## 쟁점 93누12503-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "부가가치세 과세거래에 해당하고"

**미증명** (rule_gap): 다툼은 기부채납이 점용권과 대가관계에 있는지(국가에 무상 공급이면 면세)다. Supplied는 대가와 면세를 보지 않아 그것만 증명하면 다툼을 지나친다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 가설역사를 건축하여" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "철도청에 기부채납하였는데" -/
  f2 : w.cause = some .transfer
  /-- [s9] 원문: "철도청에 기부채납하였는데" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C93Nu12503
