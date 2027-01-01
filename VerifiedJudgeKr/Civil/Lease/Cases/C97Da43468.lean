import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-01-23 선고 97다43468 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1998-01-23_97다43468.md` (sha256 `3c86c7983316224f…`).
문장 대장: `docs/lease3/ledger/97다43468.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C97Da43468

namespace I1

/-!
## 쟁점 97다43468-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "원고로서는 그 임대차계약서에 확정일자를 갖춘 시기에 관계없이 그 전세보증금을 이 사건 대지 및 건물에 관한 경락대금에서 피고보다 우선하여 변제받을 수는 없다고 판단하였는바, 이를 위에서 본 법리와 기록과 대조하여 살펴보면, 원심의 그 판단은 옳다고 여겨지고"

이 판결이 스스로 세운 법리로 증명함: re_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 이 사건 주택의 임차인으로서" -/
  f1 : w.leased = true
  /-- [s10] 원문: "원고가 이 사건 주택의 임차인으로서" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "피고가 1995. 12. 16. 이 사건 대지 및 건물에 관하여 근저당권설정등기를 마친" -/
  f4 : w.rival = .secured
  /-- [s10] 원문: "피고가 1995. 12. 16. 이 사건 대지 및 건물에 관하여 근저당권설정등기를 마친" -/
  f5 : w.rivalDate = some 19951216
  /-- [s10] 원문: "1996. 1. 26. 그 주민등록을 일시 다른 곳으로 이전하였다가" -/
  f6 : w.movedAway = some 19960126
  /-- [s10] 원문: "1996. 1. 26. 그 주민등록을 일시 다른 곳으로 이전하였다가 같은 해 2. 27. 다시 원래의 주소지로 주민등록을 재전입한 사실" -/
  f7 : w.movedBack = some 19960227

theorem holding (w : World) (hf : Findings w) : ¬ Priority w := by
  refine not_priority_of_barred w (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨19951216, hf.f5, ?_⟩)))))
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨19960126, 19960227, hf.f6, hf.f7, by decide, by decide, fun h => by simp [hf.f4] at h⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    movedAway := some 19960126
    movedBack := some 19960227
    rival := .secured
    rivalDate := some 19951216 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da43468
