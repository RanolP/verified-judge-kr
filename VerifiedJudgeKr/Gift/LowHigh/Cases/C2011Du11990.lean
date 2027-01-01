import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2013-09-12 선고 2011두11990 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-12_2011두11990.md` (sha256 `2c9235913a2a0ad0…`).
문장 대장: `docs/gift35/ledger/2011두11990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2011Du11990

namespace I1

/-!
## 쟁점 2011두11990-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s15] 원문: "이와 다른 전제에서 한 피고의 이 사건 증여세 부과처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: taxpayer_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2000. 12. 29. 대통령령 제17039호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 17039
  /-- [s14] 원문: "원고가 2000. 12. 6.경 소외 1, 소외 2, 소외 3(이하 ‘소외 1 등’이라 한다)으로부터 주식회사 ○○○호텔(이하 ‘소외 회사’라 한다)의 발행주식 전부인 80,000주(이하 ‘이 사건 주식’이라 한다)를 10억 원에 양수한 사실" -/
  f4 : w.direction = .lowPurchase ∧ w.price = 1000000000
  /-- [s14] 원문: "피고는 원고가 이 사건 주식 양수 당시 소외 1 등이 출자에 의하여 지배하고 있던 소외 회사의 임원으로서 소외 1 등과 상증세법 시행령 제26조 제4항 제1호, 제19조 제2항 제2호 등이 규정한 특수관계에 있었음을 전제로" -/
  f5 : ∃ o t, w.grounds = [.reverse (.officerOfInvestee o t)]

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine ⟨Or.inr ⟨hf.f1, by simp [Pre2004, hf.f2]⟩, ?_⟩
  obtain ⟨o, t, h⟩ := hf.f5
  refine ⟨by simp [h], ?_⟩
  intro g hg
  simp [h] at hg
  subst hg
  simp [GroundRefuted, NewAct, hf.f1, Art19, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 17039
    price := 1000000000
    grounds := [.reverse (.officerOfInvestee none none)] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨rfl, rfl⟩, ⟨none, none, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2011Du11990
