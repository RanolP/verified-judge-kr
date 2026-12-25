import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-10-13 선고 95누8225 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-13_95누8225.md` (sha256 `c2c46f944d66d46d…`).
문장 대장: `docs/vat6/ledger/95누8225.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu8225

namespace I1

/-!
## 쟁점 95누8225-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "부가가치세의 과세대상이 된다 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "수입업 및 도매업을 경영하였고" -/
  f1 : w.business = some .retail
  /-- [s10] 원문: "지상 3,4층은 자신이 사용하면서 사진기재의 수입업 및 도매업을 경영" -/
  f2 : w.usedInBusiness = some true
  /-- [s10] 원문: "이 사건 건물(지하 1층, 지상 4층)을 신축" -/
  f3 : w.object = some .building
  /-- [s10] 원문: "금 3,800,000,000원에 매도하는 내용의 매매계약" -/
  f4 : w.cause = some .sale
  /-- [s10] 원문: "그 소유권이전등기를 경료하여 준" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .retail
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C95Nu8225
