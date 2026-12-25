import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-06-14 선고 2007다17475 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-06-14_2007다17475.md` (sha256 `291437e71c370185…`).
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

**미증명** (no_facts): SmallRequisites는 SmallTenant(보증금이 담보물권 취득일의 시행령 상한 이하)를 요구하는데, 판결문에 보증금 액수, 주택 소재지, 상대방(피고 은행)의 담보물권 종류와 취득일을 말하는 구절이 없다. 임대차계약 체결과 목적물이 주택인지('이 사건 부동산'으로만 적힘)도 구절이 없어 LeaseCovered도 증명되지 않는다. 경매신청 등기 전에 대항요건을 갖췄다는 요건(AuctionTimely)과 대항요건 구비(Perfected)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 부동산에 관한 경매개시결정의 기입등기 경료 전에 위 부동산을 인도받고 이에 대해 주민등록 전입신고를 마치고" -/
  f1 : ∃ a x y : Nat, w.auctionReg = some a ∧ w.delivered = some x ∧ w.registered = some y ∧ x < a ∧ y < a
  /-- [s9] 원문: "이 사건 경매절차에서의 배당요구의 종기(2005. 3. 19.)" -/
  f2 : w.demandCutoff = some 20050319
  /-- [s9] 원문: "배당요구의 종기(2005. 3. 19.) 이후인 2005. 10. 17.까지 위 요건을 유지하고 있었으므로" -/
  f3 : ∀ l : Nat, w.lostDate = some l → 20051017 ≤ l

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AuctionTimely w ∧ Perfected w ∧ ¬ PriLost w := by
  obtain ⟨a, x, y, ha, hx, hy, hxa, hya⟩ := hf.f1
  refine ⟨⟨a, max x y, ha, by omega, x, y, hx, hy, by omega, by omega⟩, ⟨max x y, x, y, hx, hy, by omega, by omega⟩, ?_⟩
  intro ⟨l, c, hl, hc, hlt⟩
  have h1 := hf.f3 l hl
  rw [hf.f2] at hc
  cases hc
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auctionReg := some 20040102
    delivered := some 20040101
    registered := some 20040101
    demandCutoff := some 20050319 }

theorem consistent : Findings model := by
  refine ⟨⟨20040102, 20040101, 20040101, rfl, rfl, rfl, by decide, by decide⟩, rfl, ?_⟩
  intro l hl
  cases hl

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da17475
