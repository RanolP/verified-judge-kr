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

**미증명** (vocab_gap): 순환: 원심과 대법원이 갈린 점이 바로 20세대의 1순위 근저당권 말소가 저당권의 포기인지다. released는 포기했는지를 적는 필드이고 말소 사실만으로는 적지 않는다. 포기로 볼 수 있다는 구절(s23)은 다툰 점에 대한 법원의 판단이라 전제로 받지 않았다. 변제받지 않은 채 스스로 말소한 사실에서 포기를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 아파트 496세대에 관하여 추가로 1순위 공동근저당권(이하 ‘1순위 근저당권’이라고 한다)을 설정해 준 사실" -/
  f1 : w.jointLien = some true
  /-- [s9] 원문: "이 사건 아파트 중 283세대에 관하여 그 판시와 같은 임의경매절차 개시결정이 내려지고, 그 경매절차에서 2007. 12. 28. 그 판시와 같은 내용의 배당표들이 작성된 사실" -/
  f2 : w.dist = some .sequential
  /-- [s9] 원문: "소외 주식회사가 이 사건 아파트 496세대를 신축함에 있어, 피고로부터 국민주택기금 203억 3,600만 원을 대출받고" -/
  f3 : w.ownerA = some .debtor
  /-- [s9] 원문: "소외 주식회사가 이 사건 아파트 496세대를 신축함에 있어, 피고로부터 국민주택기금 203억 3,600만 원을 대출받고" -/
  f4 : w.ownerB = some .debtor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.jointLien = some true ∧ w.dist = some .sequential ∧ SameSide w := by
  exact ⟨hf.f1, hf.f2, Or.inl ⟨hf.f3, hf.f4⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .debtor
    ownerB := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2009Da41250
