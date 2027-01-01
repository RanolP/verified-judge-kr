import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-06-10 선고 2002다59351 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2003-06-10_2002다59351.md` (sha256 `f8457aa2c0fedfb3…`).
문장 대장: `docs/lease3/ledger/2002다59351.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da59351

namespace I1

/-!
## 쟁점 2002다59351-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "위 주민등록이 이 사건 임대차의 공시방법으로 유효하지 않다고 판단한 데에는 심리미진 또는 주택임대차보호법상의 임대차 공시방법에 대한 법리를 오해한 위법이 있고"

**미증명** (circular): 다툰 점은 '가동'으로 한 주민등록으로 등기부상 '에이동'에 주소를 가진 것으로 인식할 수 있는지 하나다. 그 판단(a1, regPublic)을 전제로 받으면 목표의 RegNotice는 같은 말이 되고 규칙이 하는 일이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "위 소외인으로부터 임차하기로 하는 내용의 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s6] 원문: "제1심판결 별지 목록 기재 연립주택(에이동 □□□호, 이하 '이 사건 부동산'이라 한다)" -/
  f2 : w.premises = .dwelling
  /-- [s6] 원문: "이 사건 부동산'이라 한다)의 소유자인 소외인과 사이에" -/
  f3 : w.lessor = .owner
  /-- [s6] 원문: "보증금 4,000만 원" -/
  f4 : w.deposit = some 40000000
  /-- [s6] 원문: "서울 강서구 ○○2동 515의 3" -/
  f5 : w.site = some .seoul
  /-- [s6] 원문: "이 사건 부동산에 입주하여 1996. 12. 17. '서울 강서구 ○○동 515의 3 (12/7) △△ 가-□□□호'로 주민등록 전입신고를 한 사실" -/
  f6 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19961217
  /-- [s6] 원문: "1996. 12. 17. '서울 강서구 ○○동 515의 3 (12/7) △△ 가-□□□호'로 주민등록 전입신고를 한 사실" -/
  f7 : w.registered = some 19961217
  /-- [s6] 원문: "위 근저당권에 기한 임의경매절차에서 원고가 2001. 9. 3. 이 사건 부동산을 낙찰하여 그 대금을 완납한 사실" -/
  f8 : w.rival = .auctionBuyer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "통상적인 주의력을 가진 사람이라면 어렵지 않게 위 주민등록상의 '가동 □□□호'가 이 사건 부동산인 등기부상의 '에이동 □□□호'를 의미함을 인식할 수 있다고 봄이 상당하다" -/
  a1 : w.regPublic 19961217

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx, hle⟩ := hf.f6
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, 19961217, x, 19961217, hx, hf.f7, hle, Nat.le_refl _⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 40000000
    site := some .seoul
    delivered := some 19961122
    registered := some 19961217
    rival := .auctionBuyer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2002Da59351
