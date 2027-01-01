import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2010-09-30 선고 2010두8751 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-30_2010두8751.md` (sha256 `8c2ec095cdaa6efb…`).
원심: 부산고등법원 2010-04-21 선고 2009누6544, precedent-kr `세무/하급심/부산고등법원_2010-04-21_2009누6544.md` (sha256 `061fa34703929208…`).
문장 대장: `docs/inh60/ledger/2010두8751.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2010Du8751

namespace I1

/-!
## 쟁점 2010두8751-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: market_proved_in_suit, retrospective
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 일부 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "상속 개시일인 2004. 3. 1." -/
  f2 : w.baseDate = 20040301
  /-- [s12] 원문: "원심법원의 촉탁에 의하여 삼창감정평가법인은 상속 개시일인 2004. 3. 1. 당시 이 사건 근저당 부동산의 가액을 982,559,000원으로 평가하였고" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20040301 ∧ e.amount = 982559000
  /-- [원심 부산고등법원 2010-04-21 선고 2009누6544 · a18] 원문: "위 근저당권의 실제 채권액인 5억 6,000만 원을 안분하는 방법으로 이 사건 근저당 부동산의 가액을 491,232,041원으로 보고"
  상급심에서 파기·배척되지 않음: 처분의 내용이다(인정근거 a20). 상고이유는 취득가액에 관한 법리오해였고(s14) 피고가 어떤 가액으로 처분했는지는 다투어지지 않았다. -/
  f4 : w.claimUsed = true
  /-- [s12] 원문: "상속 개시일인 2004. 3. 1." -/
  f5 : w.cause = .inheritance
  /-- [원심 부산고등법원 2010-04-21 선고 2009누6544 · a18] 원문: "위 근저당권의 실제 채권액인 5억 6,000만 원을 안분하는 방법으로 이 사건 근저당 부동산의 가액을 491,232,041원으로 보고"
  상급심에서 파기·배척되지 않음: 처분의 내용이다(인정근거 a20). 상고이유는 취득가액에 관한 법리오해였고(s14) 피고가 어떤 가액으로 처분했는지는 다투어지지 않았다. -/
  f6 : w.claimValue = some 491232041

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "객관적이고 합리적인 방법으로 평가한 것으로서 이 사건 근저당 부동산의 객관적 교환가격을 적정하게 반영한" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 982559000 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PledgeBelowMarket w := by
  obtain ⟨e, he, hk, ho, hd, hamt⟩ := hf.f3
  have hn : NewLaw w := by simp [NewLaw, hf.f1]
  exact ⟨hn, Or.inr ⟨hn, Or.inl hf.f5⟩, hf.f4, _, e, hf.f6, he,
    .general e ho (ha.a1 e he hamt) (Or.inl ⟨hk, by rw [hd, hf.f2]⟩), by rw [hamt]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20040301
    evidence := [{ kind := .appraisal, amount := 982559000, date := none, own := true, asOf := some 20040301 }]
    sound := fun _ => True
    cause := .inheritance
    claimUsed := true
    claimValue := some 491232041 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e _ _
  trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2010Du8751
