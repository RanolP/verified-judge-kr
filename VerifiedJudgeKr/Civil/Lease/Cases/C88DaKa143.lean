import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1989-01-17 선고 88다카143 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1989-01-17_88다카143.md` (sha256 `b934687d90a483a0…`).
문장 대장: `docs/lease3/ledger/88다카143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C88DaKa143

namespace I1

/-!
## 쟁점 88다카143-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "그 대항력을 인정한 결론은 같으므로 정당하다"

**미증명** (no_facts): 경매로 소멸한 근저당권의 설정일이 판결문에 없다('근저당권설정이후 인 1985.2.27.', '그 퇴거이전에 설정된 근저당권'이라고만 한다). 그래서 대항요건을 갖춘 날(주민등록 1984.4.18.)이 기준일보다 앞서는지 견줄 수 없다. 점유를 시작한 날도 날짜로 적혀 있지 않다. 대법원이 실제로 판단한 것은 임차인 본인만 주민등록을 일시 옮기고 가족의 주민등록은 그대로 둔 경우 대항력을 잃지 않는다는 점인데, 규칙에서는 대항요건 상실(OppLost)이 없다는 것을 따로 증명하는 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 임차주택의 주소지에 주민등록을 마치고 점유사용하여 오다가" -/
  f1 : w.leased = true
  /-- [s12] 원문: "이 사건 임차주택의 주소지에" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "피고가 1984.4.18. 그 자녀들과 함께 이 사건 임차주택의 주소지에 주민등록을 마치고" -/
  f3 : w.registered = some 19840418
  /-- [s12] 원문: "주민등록을 마치고 점유사용하여 오다가" -/
  f4 : ∃ x : Nat, w.delivered = some x
  /-- [s14] 원문: "그 퇴거이전에 설정된 근저당권에 기한 경매절차에서 부동산을 취득한 원고" -/
  f5 : w.rival = .auctionBuyer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ Perfected w := by
  obtain ⟨x, hx⟩ := hf.f4
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, x + 19840418, x, 19840418, hx, hf.f3, by omega, by omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    registered := some 19840418
    delivered := some 19840418 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C88DaKa143
