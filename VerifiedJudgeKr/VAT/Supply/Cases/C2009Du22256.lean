import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2010-04-29 선고 2009두22256 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2009두22256.md` (sha256 `715c988fdfcb8ad9…`).
문장 대장: `docs/vat6/ledger/2009두22256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2009Du22256

namespace I1

/-!
## 쟁점 2009두22256-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "재화의 공급에 해당한다는 원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 원고(매도인)가 영위한 과세사업(사업자 지위)을 말하는 인정 문장이 없다. 철거 예정 건물의 매매·인도는 사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지 및 그 위의 이 사건 건물 및 기타 유형자산 일체" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "이 사건 매매계약에서 정한 매매대금" -/
  f2 : w.cause = some .sale
  /-- [s8] 원문: "현상대로 이 사건 건물 등을 명도 또는 인도하였고" -/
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

end VJK.VAT.Supply.Cases.C2009Du22256
