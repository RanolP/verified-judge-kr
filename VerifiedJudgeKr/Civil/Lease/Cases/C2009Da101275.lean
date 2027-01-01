import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-06-10 선고 2009다101275 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2010-06-10_2009다101275.md` (sha256 `f4f900682a47c870…`).
원심: 대전고등법원 2009-11-20 선고 2009나2024, precedent-kr `민사/하급심/대전고등법원_2009-11-20_2009나2024.md` (sha256 `161690566ed6bc17…`).
문장 대장: `docs/lease3/ledger/2009다101275.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2009Da101275

namespace I1

/-!
## 쟁점 2009다101275-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "판시 원고들은 확정일자를 갖춘 임차인으로서 피고보다 우선하여 변제받을 권리가 있다고 판단하고"

**미증명** (no_facts): PriRequisites에는 상대방의 담보물권 취득일(2005. 3. 21.) 전에 인도와 주민등록을 마쳤다는 사실(EffectiveBefore)이 필요한데, 판결문에는 판시 원고들의 인도일·주민등록일이나 그것이 2005. 3. 21. 전이라는 구절이 없다(확정일자가 그 전이라는 구절만 있다). 임대차계약 체결을 말하는 사실 구절도 없다. 대지 저당권 설정 뒤 신축된 건물의 환가대금에서만 우선한다는 부분은 규칙 밖(우선변제 금액·대지 경매)이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f1 : w.rival = .secured
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f2 : w.rivalDate = some 20050321
  /-- [s12] 원문: "2005. 3. 21. 전에 판시 원고들이 확정일자를 받았으므로" -/
  f3 : ∃ f : Nat, w.fixedDate = some f ∧ f < 20050321
  /-- [s12] 원문: "이 사건 태영아파트" -/
  f4 : w.premises = .dwelling

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.rival = .secured ∨ w.rival = .creditor) ∧ ∃ r : Nat, w.rivalDate = some r ∧ (∃ f : Nat, w.fixedDate = some f ∧ f < r) ∧ (w.rival = .secured → 19891230 ≤ r) := by
  exact ⟨Or.inl hf.f1, 20050321, hf.f2, hf.f3, fun _ => by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20050321
    fixedDate := some 20050101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다101275-2 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s12] 원문: "위 2005. 3. 21.을 기준으로 3,000만 원 이하의 임차인 중 1,200만 원을 소액임차인으로서 우선하여 변제받을 수 있다고 판단한 것은 위 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: new_building_base
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f1 : w.rival = .secured
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f2 : w.rivalDate = some 20050321
  /-- [s29] 원문: "태영아파트의 소재지인 천안시" -/
  f3 : w.site = some .other
  /-- [s12] 원문: "이 사건 태영아파트" -/
  f4 : w.premises = .dwelling
  /-- [원심 대전고등법원 2009-11-20 선고 2009나2024 · a121] 원문: "각 해당 아파트에 관하여 임대차보증금 1,300만 원으로 하는 각 임대차계약을 체결하고"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실)로 인정했고, 피고의 상고이유는 소액임차인 범위의 기준 시점, 임차권 양도·전대의 적법성을 다투었을 뿐 최초 임차인의 임대차계약과 보증금은 다투지 않았다. 대법원은 상고를 기각했다. -/
  f5 : w.leased = true
  /-- [원심 대전고등법원 2009-11-20 선고 2009나2024 · a121] 원문: "임대차보증금 1,300만 원으로 하는 각 임대차계약을 체결하고"
  상급심에서 파기·배척되지 않음: 원심이 기초사실(다툼 없는 사실)로 인정했고, 피고의 상고이유는 소액임차인 범위의 기준 시점, 임차권 양도·전대의 적법성을 다투었을 뿐 최초 임차인의 임대차계약과 보증금은 다투지 않았다. 대법원은 상고를 기각했다. -/
  f6 : w.deposit = some 13000000
  /-- [원심 대전고등법원 2009-11-20 선고 2009나2024 · a105] 원문: "가. 피고는 1994. 7. 25."
  상급심에서 파기·배척되지 않음: 원심의 다툼 없는 기초사실이고 상고이유로 다투지 않았다. 대법원은 상고를 기각했다. -/
  f7 : w.landMortgage = some 19940725
  /-- [원심 대전고등법원 2009-11-20 선고 2009나2024 · a288] 원문: "1994. 7. 25. 피고가 그 대지에 근저당권을 설정한 이후에 건축된 사실"
  상급심이 수긍함: [s11] "신축건물에 대하여 담보물권을 취득한 때를 기준으로 소액임차인 및 소액보증금의 범위를 정하여야 할 것이다" -/
  f8 : ∃ b : Nat, w.builtOn = some b ∧ 19940725 < b

theorem holding (w : World) (hf : Findings w) : SmallTenant w ∧ NewBuildingLien w := by
  obtain ⟨b, hb, hlt⟩ := hf.f8
  exact ⟨smallTenant_intro w 20050321 .other 13000000 30000000 hf.f1 hf.f2 (locIs_plain w .other .other hf.f3 rfl) hf.f6 (by decide) rfl (by decide),
    hf.f1, 19940725, b, 20050321, hf.f7, hb, hf.f2, hlt, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20050321
    site := some .other
    deposit := some 13000000
    landMortgage := some 19940725
    builtOn := some 19960101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009다101275-3 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s19] 원문: "위 법리에 부합하는 것이어서 그 결론에 있어서 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 쟁점은 임차권 양수인·전차인이 원래 임차인의 대항력과 확정일자를 원용하여 우선변제권을 행사(대위 행사)할 수 있는지, 임대인의 동의 없는 양도·전대가 적법한지다. 규칙은 임차권의 양도·전대와 간접점유를 다루지 않는다. 원래 임차인의 인도일·주민등록일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f1 : w.rival = .secured
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f2 : w.rivalDate = some 20050321
  /-- [s19] 원문: "2005. 3. 21. 전에 확정일자를 갖춘 임차인으로서" -/
  f3 : ∃ f : Nat, w.fixedDate = some f ∧ f < 20050321

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20050321
    fixedDate := some 20050101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2009다101275-4 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s29] 원문: "임대주택법 소정의 적법한 임차권 양수인 내지 전차인이라고 할 수 없다고 판단하였는바, 원심의 판단은 위 법리에 따른 것으로 기록에 비추어 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 원고 22·23·24의 권리를 부정한 이유는 임대주택법상 양도·전대 요건(근무·생업 등의 사유로 다른 시·군·구로 퇴거)을 갖추지 못해 적법한 임차권 양수인·전차인이 아니고 원래 임차인의 대항력이 유지된다고 볼 수 없다는 것이다. 규칙은 임차권의 양도·전대를 다루지 않으며, 이 사유는 PriDefeated의 어느 갈래(통정허위표시, 임대권한 없음, 공시 효력 없음, 대항요건 상실, 구법 단서)에도 들지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f1 : w.rival = .secured
  /-- [s19] 원문: "이 사건 태영아파트에 관한 피고 명의의 근저당권 설정일인 2005. 3. 21." -/
  f2 : w.rivalDate = some 20050321
  /-- [s29] 원문: "태영아파트의 소재지인 천안시" -/
  f3 : w.site = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20050321
    site := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.Lease.Cases.C2009Da101275
