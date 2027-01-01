import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-06-14 선고 2007다17475 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-06-14_2007다17475.md` (sha256 `291437e71c370185…`).
원심: 서울남부지방법원 2007-02-01 선고 2006나4835, precedent-kr `민사/하급심/서울남부지방법원_2007-02-01_2006나4835.md` (sha256 `668c08099369a3bd…`).
문장 대장: `docs/lease3/ledger/2007다17475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da17475

namespace I1

/-!
## 쟁점 2007다17475-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "주택임대차보호법 제8조 제1항의 소액보증금을 최우선 배당받을 수 있는 요건을 갖추었다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: requisites_until_cutoff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 부동산에 관한 경매개시결정의 기입등기 경료 전에 위 부동산을 인도받고 이에 대해 주민등록 전입신고를 마치고" -/
  f1 : ∃ a x y : Nat, w.auctionReg = some a ∧ w.delivered = some x ∧ w.registered = some y ∧ x < a ∧ y < a
  /-- [s9] 원문: "이 사건 경매절차에서의 배당요구의 종기(2005. 3. 19.)" -/
  f2 : w.demandCutoff = some 20050319
  /-- [s9] 원문: "배당요구의 종기(2005. 3. 19.) 이후인 2005. 10. 17.까지 위 요건을 유지하고 있었으므로" -/
  f3 : ∀ l : Nat, w.lostDate = some l → 20051017 ≤ l
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a23] 원문: "이 사건 부동산 중 방 1개, 거실, 화장실을 보증금 16,000,000원에 임차하기로 하는 내용의 임대차계약서를 작성하였고"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실 등)로 인정했고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원은 상고를 기각했다. -/
  f4 : w.leased = true
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a23] 원문: "방 1개, 거실, 화장실을 보증금 16,000,000원에 임차하기로 하는 내용의 임대차계약서를 작성하였고"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실 등)로 인정했고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원은 상고를 기각했다. -/
  f5 : w.deposit = some 16000000
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a17] 원문: "제1순위 근저당권설정등기를 경료하였고"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실 등)로 인정했고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원은 상고를 기각했다. -/
  f6 : w.rival = .secured
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a16] 원문: "서울남부지방법원 영등포등기소 2002. 7. 25. 접수 제45629호로 채권최고액 111,600,000원"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실 등)로 인정했고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원은 상고를 기각했다. -/
  f7 : w.rivalDate = some 20020725
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a16] 원문: "별지 목록 기재 부동산(이하 ‘이 사건 부동산’이라 한다)에 관하여 서울남부지방법원 영등포등기소"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실 등)로 인정했고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원은 상고를 기각했다. -/
  f8 : ∃ s : Site, w.site = some s
  /-- [원심 서울남부지방법원 2007-02-01 선고 2006나4835 · a43] 원문: "원고는 그 때부터 2005. 10. 17.까지 이 사건 부동산에 전입신고를 하여 두고 거주한 사실을 인정할 수 있는바"
  상급심에서 파기·배척되지 않음: 원심 인정사실이고, 상고이유는 대항요건의 존속 시기와 가정공동생활 합산만 다투었다. 대법원도 2005. 10. 17.까지 요건을 유지했다고 했다(s9). -/
  f9 : w.usedAsHome = true

theorem holding (w : World) (hf : Findings w) : SmallRequisites w ∧ KeptToCutoff w := by
  obtain ⟨a, x, y, hau, hx, hy, hxa, hya⟩ := hf.f1
  have ht : AuctionTimely w := ⟨a, max x y, hau, by omega, x, y, hx, hy, by omega, by omega⟩
  have hl : ∃ (l : Loc) (lim : Nat), LocIs w l ∧ limitAt 20020725 l = some lim ∧ 16000000 ≤ lim := by
    obtain ⟨s, hs⟩ := hf.f8
    by_cases ho : w.overcrowded
    · cases s <;> first
        | exact ⟨_, _, ⟨_, hs, rfl⟩, rfl, by decide⟩
        | exact ⟨_, _, ⟨_, hs, Or.inl ⟨ho, rfl⟩⟩, rfl, by decide⟩
    · cases s <;> first
        | exact ⟨_, _, ⟨_, hs, rfl⟩, rfl, by decide⟩
        | exact ⟨_, _, ⟨_, hs, Or.inr ⟨ho, rfl⟩⟩, rfl, by decide⟩
  obtain ⟨l, lim, h1, h2, h3⟩ := hl
  exact ⟨⟨⟨hf.f4, Or.inr (Or.inr hf.f9)⟩, smallTenant_intro w 20020725 l 16000000 lim hf.f6 hf.f7 h1 hf.f5 (by decide) h2 h3, Or.inl ht⟩,
    20050319, hf.f2, fun l hl => Nat.le_trans (by decide) (hf.f3 l hl)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auctionReg := some 20050107
    delivered := some 20040816
    registered := some 20040816
    demandCutoff := some 20050319
    deposit := some 16000000
    rival := .secured
    rivalDate := some 20020725
    site := some .seoul
    usedAsHome := true }

theorem consistent : Findings model := by
  refine ⟨⟨20050107, 20040816, 20040816, rfl, rfl, rfl, by decide, by decide⟩, rfl, ?_, rfl, rfl, rfl, rfl, ⟨.seoul, rfl⟩, rfl⟩
  intro l hl
  cases hl

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da17475
