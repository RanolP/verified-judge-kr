import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1997-12-12 선고 97다22393 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1997-12-12_97다22393.md` (sha256 `fbbf99410731202f…`).
문장 대장: `docs/lease3/ledger/97다22393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C97Da22393

namespace I1

/-!
## 쟁점 97다22393-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "원고는 피고보다 선순위 권리자로서 경매대금에서 우선배당받아야 한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fixed_date_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 1994. 9. 15. 원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결한 후" -/
  f1 : w.leased = true
  /-- [s8] 원문: "원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결" -/
  f3 : w.lessor = .owner
  /-- [s8] 원문: "피고가 1994. 9. 15. 원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결한 후 같은 달 16일 입주 및 전입신고를 함" -/
  f4 : w.delivered = some 19940916
  /-- [s8] 원문: "피고가 1994. 9. 15. 원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결한 후 같은 달 16일 입주 및 전입신고를 함" -/
  f5 : w.registered = some 19940916
  /-- [s8] 원문: "피고가 1994. 9. 15. 원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결한 후 같은 달 16일 입주 및 전입신고를 함과 아울러 임대차계약서에 법 소정의 확정일자를 받았고" -/
  f6 : w.fixedDate = some 19940916
  /-- [s8] 원문: "원고가 원심 판시 아파트에 관하여 근저당권설정등기를 경료한" -/
  f7 : w.rival = .secured
  /-- [s8] 원문: "피고가 1994. 9. 15. 원심 판시 아파트에 관하여 그 소유자인 소외 삼보건설 주식회사와 임대차계약을 체결한 후 같은 달 16일 입주 및 전입신고를 함과 아울러 임대차계약서에 법 소정의 확정일자를 받았고, 같은 날 원고가 원심 판시 아파트에 관하여 근저당권설정등기를 경료한" -/
  f8 : w.rivalDate = some 19940916

theorem holding (w : World) (hf : Findings w) : ¬ Priority w := by
  exact not_priority_of_not_effective w 19940916 (Or.inl hf.f7) hf.f8
    (not_effective_of_registered_late w 19940916 19940916 hf.f5 (Nat.le_refl _))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19940916
    registered := some 19940916
    fixedDate := some 19940916
    rival := .secured
    rivalDate := some 19940916 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da22393
