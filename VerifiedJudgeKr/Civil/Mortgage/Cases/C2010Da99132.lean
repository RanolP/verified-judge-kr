import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2011-10-13 선고 2010다99132 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2011-10-13_2010다99132.md` (sha256 `a11b7684a384a788…`).
문장 대장: `docs/mort360/ledger/2010다99132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2010Da99132

namespace I1

/-!
## 쟁점 2010다99132-1 — 보정용

법원의 결론: 포기한 한도에서 후순위자에게 우선하지 못한다
[s20] 원문: "피고는 소외 2 지분에 관한 근저당권을 포기하지 않았더라면 원고가 대위할 수 있었던 한도에서 원고에 우선하여 배당받을 수는 없다"

**미증명** (vocab_gap): 순환: 소외 2의 지분은 포기(2009. 7. 8.)와 배당(2009. 8. 4.) 전인 2008. 10. 9. 상진개발로 넘어갔고, 그 양도가 후순위자의 지위에 영향을 주는지가 다툰 점이다(s12, s13, s18, s19). ownerB를 "후순위권을 설정할 때의 지위"인 채무자로 적으면 어휘의 약속이 그 답을 미리 정하므로 전제에서 뺐다. 설정 뒤의 양도와 그 시점을 담는 필드도, 양도가 영향을 주지 않는다는 법리도 규칙에 없다. 변제받기 전의 포기라는 것과, 소외 2 지분을 채무자 소유로 보면 결론이 나온다는 것까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "소외 1 및 소외 2가 공동채무자로서 피고로부터 차용한 대출금의 담보를 위하여 소외 1 및 소외 2의 공유인 이 사건 각 부동산에 근저당권을 설정한 것" -/
  f1 : w.jointLien = some true
  /-- [s14] 원문: "이 사건 각 부동산 중 소외 1 지분에 관하여 임의경매절차(이하 ‘이 사건 경매절차’라고 한다)가 진행되어" -/
  f2 : w.dist = some .sequential
  /-- [s17] 원문: "소외 1 및 소외 2가 공동채무자로서 피고로부터 차용한 대출금의 담보를 위하여 소외 1 및 소외 2의 공유인" -/
  f3 : w.ownerA = some .debtor
  /-- [s14] 원문: "피고는 2009. 7. 8. 제1순위 근저당권 중 소외 2 지분에 관한 근저당권을 포기하는 내용(등기원인 : 2009. 7. 8. 자 지분포기)의 근저당권변경등기를 마친 사실" -/
  f4 : w.released = some true
  /-- [s14] 원문: "피고는 2009. 7. 8. 제1순위 근저당권 중 소외 2 지분에 관한 근저당권을 포기하는 내용" -/
  f5 : w.releasedOn = some 20090708
  /-- [s14] 원문: "법원은 2009. 8. 4. 이 사건 경매절차의 배당기일에 소외 1 지분의 매각대금에서 실제 배당할 금액 1,284,340,463원 중 4,259,470원을 조세채권자인 부산광역시 수영구에, 나머지 1,280,080,993원을 피고에게 각 배당하였고" -/
  f6 : w.seniorPaidOn = some 20090804

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReleasedUnpaid w ∧ (w.ownerB = some .debtor → PriorityLostByRelease w) := by
  have h : ReleasedUnpaid w := ⟨hf.f4, Or.inr ⟨_, _, hf.f5, hf.f6, by decide⟩⟩
  exact ⟨h, fun hb => ⟨h, Or.inl ⟨hf.f1, hf.f2, Or.inl ⟨hf.f3, hb⟩⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .debtor
    released := some true
    releasedOn := some 20090708
    seniorPaidOn := some 20090804 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다99132-2 — 보정용

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s19] 원문: "제3자인 상진개발에게 양도되었다는 사정에 의해 영향을 받지 않는다"

**미증명** (vocab_gap): 순환: ownerB를 "후순위권을 설정할 때의 지위"로 적는 어휘의 약속이 다툰 점(그 뒤의 양도가 대위 지위에 영향을 주는가)의 답을 이미 정한다. 설정 뒤 제3자에게 양도된 사실(2008. 10. 9. 상진개발로 이전)과 그 시점을 담는 필드가 없어 영향이 없다는 결론을 사실에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "소외 1 및 소외 2가 공동채무자로서 피고로부터 차용한 대출금의 담보를 위하여 소외 1 및 소외 2의 공유인 이 사건 각 부동산에 근저당권을 설정한 것" -/
  f1 : w.jointLien = some true
  /-- [s14] 원문: "이 사건 각 부동산 중 소외 1 지분에 관하여 임의경매절차(이하 ‘이 사건 경매절차’라고 한다)가 진행되어" -/
  f2 : w.dist = some .sequential
  /-- [s17] 원문: "소외 1 및 소외 2가 공동채무자로서 피고로부터 차용한 대출금의 담보를 위하여 소외 1 및 소외 2의 공유인" -/
  f3 : w.ownerA = some .debtor
  /-- [s17] 원문: "소외 1 및 소외 2가 공동채무자로서 피고로부터 차용한 대출금의 담보를 위하여 소외 1 및 소외 2의 공유인" -/
  f4 : w.ownerB = some .debtor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SameSide w := by
  exact Or.inl ⟨hf.f3, hf.f4⟩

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

end I2

end VJK.Civil.Mortgage.Cases.C2010Da99132
