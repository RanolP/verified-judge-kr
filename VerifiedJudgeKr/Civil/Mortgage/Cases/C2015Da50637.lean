import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2017-09-21 선고 2015다50637 (근저당권설정등기말소등기절차이행등)

원문: precedent-kr `민사/대법원/대법원_2017-09-21_2015다50637.md` (sha256 `cbd83ca86e422ee9…`).
문장 대장: `docs/mort360/ledger/2015다50637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2015Da50637

namespace I1

/-!
## 쟁점 2015다50637-1 — 검증용(사후 검증)

법원의 결론: 그 사건으로는 피담보채권이 확정되지 않는다
[s16] 원문: "이 사건 각 토지에 관한 이 사건 근저당권의 피담보채권이 확정되지 아니하고"

이 판결이 스스로 세운 법리로 증명함: fix_per_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "후순위 근저당권자인 소외 3이 2006. 8. 18. 대구지방법원 2006타경42306호로 임의경매를 신청함에 따라 진행된 경매절차(이하 ‘이 사건 경매절차’라 한다)에서, 북삼농협은 2007. 3. 26. 이 사건 근저당권에 기하여 소외 1에 대한 2005. 12. 23.자 대출원리금 합계 367,501,969원을 전액 우선배당받았다" -/
  f1 : w.happened .coPropertySale = some true

theorem holding (w : World) (hf : Findings w) : Occurred w .coPropertySale ∧ ¬ Fixes w .coPropertySale := by
  exact ⟨Or.inr hf.f1, fun h => h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .coPropertySale then some true else none }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다50637-2 — 검증용(사후 검증)

법원의 결론: 먼저 우선변제받은 만큼 나머지 목적물의 최고액이 준다
[s17] 원문: "이 사건 근저당권은 채권최고액만 위 우선배당액을 공제한 금액으로 감액되어 존속하며"

이 판결이 스스로 세운 법리로 증명함: max_deduct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "북삼농협 명의의 근저당권설정등기" -/
  f1 : w.kind = some .keun
  /-- [s11] 원문: "위 각 부동산들을 공동담보로 하여" -/
  f2 : w.jointLien = some true
  /-- [s12] 원문: "경매절차(이하 ‘이 사건 경매절차’라 한다)에서, 북삼농협은 2007. 3. 26. 이 사건 근저당권에 기하여 소외 1에 대한 2005. 12. 23.자 대출원리금 합계 367,501,969원을 전액 우선배당받았다" -/
  f3 : w.receipt = some .auctionDividend
  /-- [s10] 원문: "채권최고액을 490,000,000원으로" -/
  f4 : w.maxAmount = some 490000000
  /-- [s12] 원문: "367,501,969원을 전액 우선배당받았다" -/
  f5 : w.received = some 367501969

theorem holding (w : World) (hf : Findings w) : RemainingMax w 122498031 := by
  refine ⟨⟨hf.f1, hf.f2, _, hf.f3, Or.inl trivial⟩, _, _, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun,
    jointLien := some true,
    receipt := some .auctionDividend,
    maxAmount := some 490000000,
    received := some 367501969 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2015다50637-3 — 검증용(사후 검증)

법원의 결론: 그 채권은 (판결이 든 확정 시점을 기준으로) 근저당권으로 담보된다
[s17] 원문: "그 대출금채권이 피담보채권으로 추가되었다고 봄이 타당하다"

**미증명** (rule_gap): 법원은 추가 대출 때까지 확정되지 않았으므로 새 대출금이 담보된다고 하였다. 규칙의 SecuredAt은 확정 사건 하나를 기준으로만 담보를 말하고, 아직 확정되지 않은 동안 새로 생긴 채권이 담보된다는 술어가 없다. 확정 사건도 판결문에 없다. 또 이 대출이 담보범위에 든다(covered)는 구절은 결론 문장(s17) 자체라서 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "후순위 근저당권자인 소외 3이 2006. 8. 18. 대구지방법원 2006타경42306호로 임의경매를 신청함에 따라 진행된 경매절차(이하 ‘이 사건 경매절차’라 한다)에서, 북삼농협은 2007. 3. 26. 이 사건 근저당권에 기하여 소외 1에 대한 2005. 12. 23.자 대출원리금 합계 367,501,969원을 전액 우선배당받았다" -/
  f1 : w.happened .coPropertySale = some true
  /-- [s14] 원문: "2007. 10. 31. 소외 1에게 추가로 80,000,000원을 대출하였는데" -/
  f2 : w.principalOn = some 20071031
  /-- [s17] 원문: "그 후 북삼농협이 2007. 10. 31. 소외 1에게 추가로 80,000,000원을 대출함으로써" -/
  f3 : w.arisenAfter .coPropertySale = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AroseAfter w .coPropertySale ∧ ¬ Fixes w .coPropertySale := by
  exact ⟨Or.inl hf.f3, fun h => h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .coPropertySale then some true else none,
    principalOn := some 20071031,
    arisenAfter := fun c => if c = .coPropertySale then some true else none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Mortgage.Cases.C2015Da50637
