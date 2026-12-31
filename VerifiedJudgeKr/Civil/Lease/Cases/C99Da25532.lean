import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-07-23 선고 99다25532 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1999-07-23_99다25532.md` (sha256 `4babf0090d7121a5…`).
문장 대장: `docs/lease3/ledger/99다25532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da25532

namespace I1

/-!
## 쟁점 99다25532-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "이 사건 대지에 관한 원고의 저당권 설정 후에 신축된 이 사건 건물의 소액임차인인 피고에게는 이 사건 대지의 환가대금에 대하여 우선변제권이 인정되지 않는다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: land_mortgage_before_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 건물의 소액임차인인 피고" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 대지에 관한 원고의 저당권" -/
  f2 : w.rival = .secured
  /-- [s10] 원문: "이 사건 대지에 관한 원고의 저당권 설정 후에 신축된 이 사건 건물" -/
  f3 : ∃ m b : Nat, w.landMortgage = some m ∧ w.builtOn = some b ∧ m < b

theorem holding (w : World) (hf : Findings w) : LandBar w := by
  obtain ⟨m, b, hm, hb, hlt⟩ := hf.f3
  exact ⟨hf.f2, m, b, hm, hb, hlt⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    landMortgage := some 19950101
    builtOn := some 19960101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da25532
