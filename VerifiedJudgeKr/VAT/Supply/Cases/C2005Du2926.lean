import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2006-10-13 선고 2005두2926 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-13_2005두2926.md` (sha256 `a6a456619e282705…`).
문장 대장: `docs/vat6/ledger/2005두2926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2005Du2926

namespace I1

/-!
## 쟁점 2005두2926-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "수탁회사가 시공회사에게 재화인 이 사건 호실을 공급한 것이라 할 것이고"

**미증명** (no_facts): 원심(2004누4514)은 수탁회사의 신축·분양 신탁계약과 인수합의를 인정하나, 수탁회사가 과세사업을 영위하는 사업자라는 인정 문장은 없다(상호와 계약 내용뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 호실" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "수탁회사와 이 사건 호실에 관하여 개별적인 분양계약을 각 체결" -/
  f2 : w.cause = some .sale
  /-- [s9] 원문: "그 점유를 이전한 것으로 보인다" -/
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

end VJK.VAT.Supply.Cases.C2005Du2926
