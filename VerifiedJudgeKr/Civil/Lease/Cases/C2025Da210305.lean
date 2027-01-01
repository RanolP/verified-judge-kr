import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2026-02-26 선고 2025다210305 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2026-02-26_2025다210305.md` (sha256 `38040a68ee4de694…`).
문장 대장: `docs/lease3/ledger/2025다210305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2025Da210305

namespace I1

/-!
## 쟁점 2025다210305-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s34] 원문: "피고가 대항력과 우선변제권을 상실하였다고 본 원심판단은 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: occupant_owner_extinguishes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2012. 1. 12. 소외 1과 그 소유인 이 사건 부동산에 관하여 이 사건 임대차계약을 체결하였다" -/
  f1 : w.leased = true
  /-- [s10] 원문: "소외 1과 그 소유인 이 사건 부동산에 관하여" -/
  f2 : w.lessor = .owner
  /-- [s18] 원문: "근저당권자인 원고" -/
  f3 : w.rival = .secured
  /-- [s15] 원문: "○○은행 주식회사는 2017. 12. 8. 이 사건 부동산에 관하여 이 사건 근저당권설정등기를 마쳤고" -/
  f4 : w.rivalDate = some 20171208
  /-- [s10] 원문: "주택임대차보호법 제3조 제2항에서 정한 법인인 피고는" -/
  f5 : w.corp = some .publicHousing
  /-- [s11] 원문: "피고가 선정한 입주자인 소외 2는" -/
  f6 : w.occRole = some .designated
  /-- [s14] 원문: "2017. 12. 8. 소외 2 앞으로 소유권이전등기를 마쳐주었다" -/
  f7 : w.registrantOwned = some 20171208
  /-- [s12] 원문: "소외 2는 그 무렵 피고 및 소외 1로부터 이 사건 부동산을 인도받아 주민등록을 마쳤고" -/
  f8 : ∃ y : Nat, w.occRegistered = some y ∧ y < 20171208

theorem holding (w : World) (hf : Findings w) : OppBarred w ∧ PriBarred w := by
  obtain ⟨y, hy, hlt⟩ := hf.f8
  have hb : OwnerExtinguished w := ⟨hf.f1, 20171208, y, hf.f7, Or.inr hy, hlt⟩
  exact ⟨Or.inr (Or.inl hb), Or.inr (Or.inr (Or.inl hb))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 20171208
    corp := some .publicHousing
    occRole := some .designated
    registrantOwned := some 20171208
    occRegistered := some 20120112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2025Da210305
