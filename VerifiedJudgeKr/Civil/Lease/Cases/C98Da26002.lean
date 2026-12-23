import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-09-08 선고 98다26002 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1998-09-08_98다26002.md` (sha256 `2feff854fe0c2b88…`).
문장 대장: `docs/lease3/ledger/98다26002.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da26002

namespace I1

/-!
## 쟁점 98다26002-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "그 전날 설정등기를 마친 피고의 근저당권에 우선할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fixed_date_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1995. 10. 20.경 소외 1과 이 사건 주택에 관하여 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택에 관하여 임대차계약을 체결하고" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "원고가 1995. 10. 20.경 소외 1과 이 사건 주택에 관하여 임대차계약을 체결하고 같은 해 11. 19. 이를 인도받아" -/
  f3 : w.delivered = some 19951119
  /-- [s8] 원문: "원고가 1995. 10. 20.경 소외 1과 이 사건 주택에 관하여 임대차계약을 체결하고 같은 해 11. 19. 이를 인도받아 같은 달 27. 주민등록을 마침과 아울러 임대차계약서에 확정일자를 받았고" -/
  f4 : w.registered = some 19951127
  /-- [s8] 원문: "원고가 1995. 10. 20.경 소외 1과 이 사건 주택에 관하여 임대차계약을 체결하고 같은 해 11. 19. 이를 인도받아 같은 달 27. 주민등록을 마침과 아울러 임대차계약서에 확정일자를 받았고" -/
  f5 : w.fixedDate = some 19951127
  /-- [s8] 원문: "피고도 같은 날 위 주택에 관하여 근저당권설정등기를 마친 사실" -/
  f6 : w.rival = .secured
  /-- [s8] 원문: "원고가 1995. 10. 20.경 소외 1과 이 사건 주택에 관하여 임대차계약을 체결하고 같은 해 11. 19. 이를 인도받아 같은 달 27. 주민등록을 마침과 아울러 임대차계약서에 확정일자를 받았고, 피고도 같은 날 위 주택에 관하여 근저당권설정등기를 마친 사실" -/
  f7 : w.rivalDate = some 19951127

theorem holding (w : World) (hf : Findings w) : ¬ Priority w := by
  exact not_priority_of_not_effective w 19951127 (Or.inl hf.f6) hf.f7
    (not_effective_of_registered_late w 19951127 19951127 hf.f4 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19951119
    registered := some 19951127
    fixedDate := some 19951127
    rival := .secured
    rivalDate := some 19951127 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da26002
