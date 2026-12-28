import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1974-12-10 선고 74다998 (근저당권설정등기말소)

원문: precedent-kr `민사/대법원/대법원_1974-12-10_74다998.md` (sha256 `ca8696984f741470…`).
문장 대장: `docs/mort360/ledger/74다998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C74Da998

namespace I1

/-!
## 쟁점 74다998-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 있다
[s9] 원문: "원심은 채권최고액을 초과하는 이자까지 포함한다는 전제에서 위와 같이 판시하였음은 법률해석을 그릇하여 판단을 잘못한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: pay_max
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "최고액 금 1,000,000원의 근저당권설정등기를 한 사실" -/
  f1 : w.kind = some .keun
  /-- [s7] 원문: "최고액 금 1,000,000원" -/
  f2 : w.maxAmount = some 1000000
  /-- [s7] 원문: "원고가 소외인의 피고에 대한 채무를 담보하기 위하여 1971.12.24 원고 소유의 이 사건 임야에" -/
  f3 : w.party = some .surety
  /-- [s7] 원문: "피고는 위 근저당권을 실행하여" -/
  f4 : w.happened .ownAuction = some true
  /-- [s7] 원문: "경매절차가 진행되던 중" -/
  f5 : w.commenced = some true
  /-- [s7] 원문: "그때까지의 경매비용 금 35,120원" -/
  f6 : w.costs = some 35120
  /-- [s7] 원문: "위 채권최고액 금 1,000,000원과 그때까지의 경매비용 금 35,120원을 변제공탁한 사실" -/
  f7 : w.paid = some (.amount 1035120)
  /-- [s7] 원문: "원고는 위 채권최고액 금 1,000,000원과 그때까지의 경매비용 금 35,120원을 변제공탁한 사실" -/
  f8 : w.paidBy = some .claimant

theorem holding (w : World) (hf : Findings w) : Discharged w := by
  refine ⟨Or.inr (Or.inl ⟨.ownAuction, Or.inr hf.f4, hf.f5⟩), ⟨.claimant, hf.f8, by simp, fun _ => ⟨.surety, hf.f3, by simp⟩⟩, Or.inr ⟨hf.f1, hf.f8, Or.inl hf.f3, ?_⟩⟩
  exact Or.inr ⟨1035120, 1000000, 35120, hf.f7, hf.f2, Or.inl ⟨hf.f6, by decide⟩, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 1000000
    party := some .surety
    happened := fun c => if c = .ownAuction then some true else none
    commenced := some true
    costs := some 35120
    paid := some (.amount 1035120)
    paidBy := some .claimant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C74Da998
