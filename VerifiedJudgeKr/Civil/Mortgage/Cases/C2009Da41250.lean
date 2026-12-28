import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2009-12-10 선고 2009다41250 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-12-10_2009다41250.md` (sha256 `4279f38c5b20e190…`).
문장 대장: `docs/mort360/ledger/2009다41250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2009Da41250

namespace I1

/-!
## 쟁점 2009다41250-1 — 보정용

법원의 결론: 포기한 한도에서 후순위자에게 우선하지 못한다
[s23] 원문: "피고는 근저당권을 포기하지 않았더라면 원고가 대위할 수 있었던 한도에서는 원고에 우선하여 배당을 받을 수 없다"

이 판결이 스스로 세운 법리로 증명함: release
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "피담보채권을 변제받지도 않은 상태에서 이 사건 20세대에 설정한 1순위 근저당권을 말소함으로써" -/
  f1 : w.released = some true
  /-- [s9] 원문: "이 사건 아파트 496세대에 관하여 추가로 1순위 공동근저당권(이하 ‘1순위 근저당권’이라고 한다)을 설정해 준 사실" -/
  f2 : w.jointLien = some true
  /-- [s9] 원문: "이 사건 아파트 중 283세대에 관하여 그 판시와 같은 임의경매절차 개시결정이 내려지고, 그 경매절차에서 2007. 12. 28. 그 판시와 같은 내용의 배당표들이 작성된 사실" -/
  f3 : w.dist = some .sequential
  /-- [s9] 원문: "소외 주식회사가 이 사건 아파트 496세대를 신축함에 있어, 피고로부터 국민주택기금 203억 3,600만 원을 대출받고" -/
  f4 : w.ownerA = some .debtor
  /-- [s9] 원문: "소외 주식회사가 이 사건 아파트 496세대를 신축함에 있어, 피고로부터 국민주택기금 203억 3,600만 원을 대출받고" -/
  f5 : w.ownerB = some .debtor

theorem holding (w : World) (hf : Findings w) : PriorityLostByRelease w := by
  exact ⟨hf.f1, Or.inl ⟨hf.f2, hf.f3, Or.inl ⟨hf.f4, hf.f5⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    released := some true
    jointLien := some true
    dist := some .sequential
    ownerA := some .debtor
    ownerB := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2009Da41250
