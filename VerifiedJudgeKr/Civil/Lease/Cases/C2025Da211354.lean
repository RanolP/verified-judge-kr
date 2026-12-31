import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2025-12-04 선고 2025다211354 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2025-12-04_2025다211354.md` (sha256 `db3996c09f31e648…`).
문장 대장: `docs/lease3/ledger/2025다211354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2025Da211354

namespace I1

/-!
## 쟁점 2025다211354-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s29] 원문: "임차인인 원고는 임대차의 공시방법인 ‘주택의 인도’ 요건을 갖추었다고 보아야 하고"

이 판결이 스스로 세운 법리로 증명함: other_unit_multifamily
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 다가구주택 중 305호(이하 ‘이 사건 305호’라 한다)를 임대차보증금 40,000,000원, 차임 월 140,000원, 임대차기간 2015. 3. 27.부터 2017. 3. 26.까지로 정하여 임차하되, 원고가 선정한 입주자인 제1심공동피고 3이 이 사건 305호를 인도받기로 하는 내용의 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f1 : w.leased = true
  /-- [s15] 원문: "이 사건 다가구주택 중 305호" -/
  f2 : w.premises = .dwelling
  /-- [s15] 원문: "이 사건 다가구주택의 소유자인 피고 및 제1심공동피고 2와 사이에" -/
  f3 : w.lessor = .owner
  /-- [s15] 원문: "임대차보증금 40,000,000원" -/
  f4 : w.deposit = some 40000000
  /-- [s19] 원문: "이 사건 다가구주택을 소외인에게 매도하였고" -/
  f5 : w.rival = .transferee
  /-- [s19] 원문: "2015. 10. 13. 소외인 앞으로 소유권이전등기를 마쳐주었다" -/
  f6 : w.rivalDate = some 20151013
  /-- [s15] 원문: "주택임대차보호법 제3조 제2항에서 정한 법인인 원고는" -/
  f7 : w.corp = some .publicHousing
  /-- [s29] 원문: "원고가 선정한 입주자인 제1심공동피고 3이" -/
  f8 : w.occRole = some .designated
  /-- [s18] 원문: "제1심공동피고 3은 2015. 3. 27.경 피고 및 제1심공동피고 2로부터 이 사건 다가구주택 205호(이하 ‘이 사건 205호’라 한다)를 인도받아" -/
  f9 : ∃ x : Nat, w.occDelivered = some x ∧ 20071104 ≤ x
  /-- [s29] 원문: "이 사건 205호를 인도받고 전입신고를 마친 후 이 사건 다가구주택에서 계속 거주한" -/
  f10 : ∃ y : Nat, w.occRegistered = some y
  /-- [s18] 원문: "이 사건 다가구주택 205호" -/
  f11 : w.multiFamily = true
  /-- [s29] 원문: "당초 이 사건 임대차계약서 및 이 사건 전대차계약서에 표시된 목적물이 이 사건 305호였다고 하더라도" -/
  f12 : w.occOtherUnit = true

theorem holding (w : World) (hf : Findings w) : CorpPerfected w := by
  obtain ⟨x, hx, hge⟩ := hf.f9
  obtain ⟨y, hy⟩ := hf.f10
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f7, hf.f8, Or.inr hf.f11, x, y, hx, hy, hge⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 40000000
    rivalDate := some 20151013
    corp := some .publicHousing
    occRole := some .designated
    occDelivered := some 20150327
    occRegistered := some 20150327
    occOtherUnit := true
    multiFamily := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2025Da211354
