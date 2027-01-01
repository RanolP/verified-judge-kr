import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-08-13 선고 2000다61466 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-08-13_2000다61466.md` (sha256 `95a31629d1291925…`).
문장 대장: `docs/lease3/ledger/2000다61466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da61466

namespace I1

/-!
## 쟁점 2000다61466-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s18] 원문: "원심은 주택의 인도와 주민등록이 존속되어야 할 종기로서의 경락기일은 재경매가 되기 전의 제1차 경락기일을 의미한다고 판단하였으니, 거기에는 주택임대차보호법상 소액임차인의 우선변제권의 요건에 관한 법리를 오해한 위법이 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: last_sale_date, requisites_until_cutoff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 1은 1996. 1. 24. 소외 1로부터 이 사건 건물 중 방 2칸을 임대차보증금 1,800만 원에 임차하여" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임대차보증금 1,800만 원" -/
  f2 : w.deposit = some 18000000
  /-- [s8] 원문: "피고 1은 1996. 1. 24. 소외 1로부터 이 사건 건물 중 방 2칸을 임대차보증금 1,800만 원에 임차하여 입주하고" -/
  f3 : w.delivered = some 19960124
  /-- [s8] 원문: "1996. 1. 24. 소외 1로부터 이 사건 건물 중 방 2칸을 임대차보증금 1,800만 원에 임차하여 입주하고 그 이전에 이미 이 사건 건물 소재지에 주민등록전입신고를 마쳤고" -/
  f4 : ∃ y : Nat, w.registered = some y ∧ y ≤ 19960124
  /-- [s7] 원문: "서울 관악구 (주소 생략) 토지 및 그 지상의 이 사건 건물" -/
  f5 : w.site = some .seoul
  /-- [s11] 원문: "선순위 근저당권자인 원고" -/
  f6 : w.rival = .secured
  /-- [s12] 원문: "피고 1은 1997. 12. 26.에, 망 소외 2는 1997. 11. 21.에 각각 이 사건 건물로부터 다른 곳으로 가족과 함께 주민등록을 옮기고 이사하였다" -/
  f7 : w.lostDate = some 19971226
  /-- [s10] 원문: "1998. 7. 8. 경락기일 후에 경락대금이 완납되었다" -/
  f8 : w.paidSaleDate = some 19980708

theorem holding (w : World) (hf : Findings w) : SmallDefeated w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨19971226, 19980708, hf.f7, Or.inr hf.f8, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 18000000
    delivered := some 19960124
    registered := some 19960101
    site := some .seoul
    rival := .secured
    lostDate := some 19971226
    paidSaleDate := some 19980708 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다61466-2 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s18] 원문: "원심은 주택의 인도와 주민등록이 존속되어야 할 종기로서의 경락기일은 재경매가 되기 전의 제1차 경락기일을 의미한다고 판단하였으니, 거기에는 주택임대차보호법상 소액임차인의 우선변제권의 요건에 관한 법리를 오해한 위법이 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: last_sale_date, requisites_until_cutoff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "망 소외 2는 1996. 7. 25. 소외 1로부터 이 사건 건물 중 방 2칸을 임대차보증금 1,700만 원에 임차하여" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임대차보증금 1,700만 원" -/
  f2 : w.deposit = some 17000000
  /-- [s8] 원문: "망 소외 2는 1996. 7. 25. 소외 1로부터 이 사건 건물 중 방 2칸을 임대차보증금 1,700만 원에 임차하여 입주하고" -/
  f3 : w.delivered = some 19960725
  /-- [s8] 원문: "1996. 8. 26. 이 사건 건물 소재지에 주민등록전입신고를 마쳤다" -/
  f4 : w.registered = some 19960826
  /-- [s7] 원문: "서울 관악구 (주소 생략) 토지 및 그 지상의 이 사건 건물" -/
  f5 : w.site = some .seoul
  /-- [s11] 원문: "선순위 근저당권자인 원고" -/
  f6 : w.rival = .secured
  /-- [s12] 원문: "피고 1은 1997. 12. 26.에, 망 소외 2는 1997. 11. 21.에 각각 이 사건 건물로부터 다른 곳으로 가족과 함께 주민등록을 옮기고 이사하였다" -/
  f7 : w.lostDate = some 19971121
  /-- [s10] 원문: "1998. 7. 8. 경락기일 후에 경락대금이 완납되었다" -/
  f8 : w.paidSaleDate = some 19980708

theorem holding (w : World) (hf : Findings w) : SmallDefeated w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨19971121, 19980708, hf.f7, Or.inr hf.f8, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 17000000
    delivered := some 19960725
    registered := some 19960826
    site := some .seoul
    rival := .secured
    lostDate := some 19971121
    paidSaleDate := some 19980708 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2000Da61466
