import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2003-01-10 선고 2002두8800 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-01-10_2002두8800.md` (sha256 `f7d1fa04f37fed58…`).
문장 대장: `docs/vat6/ledger/2002두8800.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2002Du8800

namespace I1

/-!
## 쟁점 2002두8800-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "사업양도에 해당하지 않는다고 판단한 것은 모두 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: business_identity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부동산임대업을 영위하다가" -/
  f1 : w.business = some .rental
  /-- [s9] 원문: "이 사건 건물을 신축하여 부동산임대업을 영위" -/
  f2 : w.usedInBusiness = some true
  /-- [s9] 원문: "이 사건 건물을 신축하여" -/
  f3 : w.object = some .building
  /-- [s9] 원문: "이 사건 건물을 매도한 후" -/
  f4 : w.cause = some .sale
  /-- [s9] 원문: "원고가 지하 1층, 지상 5층의 이 사건 건물을 신축하여 부동산임대업을 영위하다가 1999. 7. 27. ○○의료재단" -/
  f5 : w.actor = some .supplier
  /-- [s9] 원문: "1999. 7. 27. ○○의료재단(이하 '○○의료재단'이라고 한다)에게 이 사건 건물을 매도한" -/
  f6 : w.date = 19990727
  /-- [s9] 원문: "그 후 이 사건 건물을 전혀 임대하지 아니한 사실" -/
  f7 : w.transfereeSameBusiness = some false

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ NotBusinessTransfer w := by
  refine ⟨⟨Or.inl hf.f3, Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, Or.inr (Or.inr (Or.inl ⟨by simp [hf.f6], hf.f7⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    date := 19990727
    transfereeSameBusiness := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2002Du8800
