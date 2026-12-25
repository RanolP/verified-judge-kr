import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-04-12 선고 2000다70460 (임대차보증금반환)

원문: precedent-kr `민사/대법원/대법원_2002-04-12_2000다70460.md` (sha256 `cd9a69ba4e7d8256…`).
문장 대장: `docs/lease3/ledger/2000다70460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da70460

namespace I1

/-!
## 쟁점 2000다70460-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "피고는 주택임대차보호법 제3조 제2항에 의하여 원고와 주식회사 대승 사이의 임대차계약상 임대인의 지위를 승계하였다고 보아야 할 것이고"

**미증명** (rule_gap): 법원이 판단한 것은 신탁을 원인으로 소유권이전등기를 받은 수탁자가 법 제3조 제2항의 양수인으로서 임대인의 지위를 승계하는지다. 양수인의 임대인 지위 승계와 수탁자가 양수인에 해당하는지는 규칙에 없다(Rival.transferee는 매매·증여·교환 등으로 소유권을 취득한 사람을 말하고, 수탁자가 여기에 드는지가 바로 이 판결의 판단이어서 사실로 옮기지 않았다). 또 인도일, 전입신고일, 신탁 소유권이전등기일이 판결문에 없어 OppRequisites w의 EffectiveBefore도 끌어낼 수 없다. 적용 범위와 대항요건 구비만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 주식회사 대승으로부터, 위 회사가 신축한 임대아파트 중 1세대를 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "위 회사가 신축한 임대아파트 중 1세대를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임차주택의 인도와 전입신고를 마침으로써" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s9] 원문: "임차주택의 인도와 전입신고를 마침으로써" -/
  f4 : ∃ y : Nat, w.registered = some y

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨y, hy⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, max x y, x, y, hx, hy, Nat.le_max_left x y, Nat.le_max_right x y⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19990101
    registered := some 19990101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da70460
