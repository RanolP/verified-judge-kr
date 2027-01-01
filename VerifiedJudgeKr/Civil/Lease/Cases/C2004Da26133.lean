import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-06-21 선고 2004다26133 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-06-21_2004다26133.md` (sha256 `d105826711434823…`).
원심: 서울고등법원 2004-04-27 선고 2003나40653, precedent-kr `민사/하급심/서울고등법원_2004-04-27_2003나40653.md` (sha256 `216c3086abf2a683…`).
문장 대장: `docs/lease3/ledger/2004다26133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2004Da26133

namespace I1

/-!
## 쟁점 2004다26133-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "원고들이 그 대지의 환가대금으로부터 피고의 채권에 우선하여 보증금을 배당받을 수 있다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: land_proceeds, unregistered_house
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 미등기 다세대주택의 임차인인 원고들" -/
  f1 : w.leased = true
  /-- [s16] 원문: "이 사건 미등기 다세대주택의 임차인인 원고들" -/
  f2 : w.premises = .dwelling
  /-- [s16] 원문: "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로, 피고의 근저당권에 기하여 신청된 이 사건 대지에 관한 경매절차" -/
  f3 : w.rival = .secured
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a20] 원문: "1997. 3. 1. 입주하여 같은 달 4. 그 곳으로 전입신고를 마치고"
  상급심이 수긍함: [s16] "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로" -/
  f4 : w.delivered = some 19970301
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a20] 원문: "1997. 3. 1. 입주하여 같은 달 4. 그 곳으로 전입신고를 마치고"
  상급심이 수긍함: [s16] "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로" -/
  f5 : w.registered = some 19970304
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a20] 원문: "1997. 3. 1. 입주하여 같은 달 4. 그 곳으로 전입신고를 마치고 같은 달 8. 위 임대차계약서에 확정일자까지 받았고"
  상급심이 수긍함: [s16] "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로" -/
  f6 : w.fixedDate = some 19970308
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a32] 원문: "소외 5는 1998. 10. 7. 이 사건 대지에 관하여"
  상급심이 수긍함: [s16] "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로" -/
  f7 : w.rivalDate = some 19981007
  /-- [s16] 원문: "이 사건 미등기 다세대주택" -/
  f8 : w.unregisteredHouse = true
  /-- [s16] 원문: "피고의 근저당권에 기하여 신청된 이 사건 대지에 관한 경매절차에서" -/
  f9 : w.landOnlySale = true
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a16] 원문: "소외 1은 그 소유인 광주군 퇴촌면"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정한 기초사실이고, 상고이유는 미등기 주택 임차인의 대지 환가대금 우선변제권만 다투었다. 대법원은 상고를 기각했다. -/
  f10 : w.landByLessor = true
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a32] 원문: "소외 5는 1998. 10. 7. 이 사건 대지에 관하여"
  상급심이 수긍함: [s16] "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로" -/
  f11 : w.landMortgage = some 19981007
  /-- [원심 서울고등법원 2004-04-27 선고 2003나40653 · a90] 원문: "피고가 이 사건 대지에 관한 저당권 설정 당시에 이미 다세대주택이 존재하고 있었고"
  상급심에서 파기·배척되지 않음: 임차인들이 1997. 3.까지 입주했다는 기초사실과 맞고 상고이유로 다투지 않았다. 대법원은 상고를 기각했다. -/
  f12 : ∃ b : Nat, w.builtOn = some b ∧ b ≤ 19981007

theorem holding (w : World) (hf : Findings w) : PriRequisites w ∧ LandReach w ∧ w.unregisteredHouse = true := by
  have he : EffectiveBefore w 19981007 :=
    effective_intro w 19981007 19970301 19970304 hf.f4 hf.f5 (by decide) (by decide)
  obtain ⟨b, hb, hle⟩ := hf.f12
  exact ⟨⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inr ⟨Or.inl hf.f3, 19981007, hf.f7, ⟨he, 19970308, hf.f6, by decide⟩, fun _ => by decide⟩⟩,
    ⟨hf.f9, hf.f10, 19981007, b, hf.f11, hb, hle⟩, hf.f8⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    delivered := some 19970301
    registered := some 19970304
    fixedDate := some 19970308
    rivalDate := some 19981007
    unregisteredHouse := true
    landOnlySale := true
    landByLessor := true
    landMortgage := some 19981007
    builtOn := some 19970201 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2004Da26133
