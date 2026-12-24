import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1998-02-13 선고 96누19550 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-13_96누19550.md` (sha256 `d06e44c971b8d1e6…`).
문장 대장: `docs/vat6/ledger/96누19550.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C96Nu19550

namespace I1

/-!
## 쟁점 96누19550-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "부동산매매업의 일환으로 이루어진 것이라고 판단한 것은 정당"

**미증명** (rule_gap): 다툼은 부동산매매업의 일환인지다. 법원은 1986~1990년의 거래 태양·규모·횟수·보유기간을 사회통념으로 종합했고, 과세기간별 횟수 기준을 적용하지 않았다. 계속·반복성을 끌어내는 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "근린생활시설(제3 건물)을" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "소외 주식회사 한남체인에 양도하였으며" -/
  f2 : w.cause = some .sale
  /-- [s9] 원문: "소외 주식회사 한남체인에 양도하였으며" -/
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

end I1

end VJK.VAT.Supply.Cases.C96Nu19550
