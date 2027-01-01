import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-01-05 선고 2000다47682 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2001-01-05_2000다47682.md` (sha256 `af82a88d7d285181…`).
문장 대장: `docs/lease3/ledger/2000다47682.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da47682

namespace I1

/-!
## 쟁점 2000다47682-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "반소피고는 그러한 사유를 들어 그에 앞서 담보권을 취득한 반소원고나 그 담보권에 기한 환가절차에서 이 사건 건물을 취득하는 취득자에 대하여 자신의 임차권을 주장할 수 없으며"

이 판결이 스스로 세운 법리로 증명함: security_title
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "반소피고는 1995. 3. 29. 소외 2를 대리한 소외 3, 소외 4로부터 이 사건 건물을 임대차보증금을 금 30,000,000원, 임대차기간을 1995. 4. 2.부터 12개월로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 건물을 포함한 12세대의 다세대주택" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "잔대금 지급채무의 담보를 위하여 그에 관하여 1993. 8. 7. 자로 반소원고 등 명의로 각 소유권보존등기를 하여 둔 사실" -/
  f3 : w.rival = .secured
  /-- [s8] 원문: "잔대금 지급채무의 담보를 위하여 그에 관하여 1993. 8. 7. 자로 반소원고 등 명의로 각 소유권보존등기를 하여 둔 사실" -/
  f4 : w.rivalDate = some 19930807
  /-- [s8] 원문: "1995. 4. 12. 전입신고를 마친 이래" -/
  f5 : w.registered = some 19950412
  /-- [s8] 원문: "임대차보증금을 금 30,000,000원" -/
  f6 : w.deposit = some 30000000

theorem holding (w : World) (hf : Findings w) : ¬ Opposable w := by
  exact not_opposable_of_not_effective w 19930807 (by simp [refDate, hf.f3, hf.f4])
    (not_effective_of_registered_late w 19930807 19950412 hf.f5 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19930807
    registered := some 19950412
    deposit := some 30000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da47682
