import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-12-11 선고 98다34584 (배당이의의소)

원문: precedent-kr `민사/대법원/대법원_1998-12-11_98다34584.md` (sha256 `64bacdac239dfa44…`).
문장 대장: `docs/lease3/ledger/98다34584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da34584

namespace I1

/-!
## 쟁점 98다34584-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "피고는 재전입시 다시 확정일자를 받지 않았다고 하더라도 경매절차에서 원고보다 우선하여 보증금을 변제받을 수 있다고 판단한 것은 이와 같은 견해에 따른 것이어서 정당하고"

이 판결이 스스로 세운 법리로 증명함: fixed_date_carries, re_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 아파트의 임차인인 피고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 아파트의 임차인인 피고" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가 같은 달 14. 자로 재전입하였고" -/
  f3 : w.registered = some 19950614
  /-- [s9] 원문: "원고는 그 이후인 같은 해 10. 13. 이 사건 아파트에 관하여 그의 명의로 근저당권설정등기를 경료한 사실" -/
  f4 : w.rival = .secured
  /-- [s9] 원문: "주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가 같은 달 14. 자로 재전입하였고, 원고는 그 이후인 같은 해 10. 13. 이 사건 아파트에 관하여 그의 명의로 근저당권설정등기를 경료한 사실" -/
  f5 : w.rivalDate = some 19951013
  /-- [s9] 원문: "피고가 주택임대차보호법에 의한 대항요건과 임대차계약서상에 확정일자를 갖춘 후 이 사건 아파트에 계속 거주하면서 다만 주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가" -/
  f6 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19950605
  /-- [s9] 원문: "피고가 주택임대차보호법에 의한 대항요건과 임대차계약서상에 확정일자를 갖춘 후 이 사건 아파트에 계속 거주하면서 다만 주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가" -/
  f7 : ∃ f : Nat, w.fixedDate = some f ∧ f ≤ 19950605
  /-- [s9] 원문: "다만 주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가" -/
  f8 : w.movedAway = some 19950605
  /-- [s9] 원문: "주민등록만 1995. 6. 5. 자로 다른 곳으로 이전하였다가 같은 달 14. 자로 재전입하였고" -/
  f9 : w.movedBack = some 19950614
  /-- [s9] 원문: "이 사건 아파트에 계속 거주하면서 다만 주민등록만" -/
  f10 : w.stayedOn = true

theorem holding (w : World) (hf : Findings w) : PriRequisites w ∧ FixedDateCarried w := by
  obtain ⟨x, hx, hxl⟩ := hf.f6
  obtain ⟨f, hfd, hfl⟩ := hf.f7
  exact ⟨⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inr ⟨Or.inl hf.f4, 19951013, hf.f5,
    ⟨effective_intro w 19951013 x 19950614 hx hf.f3 (by omega) (by decide), f, hfd, by omega⟩, fun _ => by decide⟩⟩,
    hf.f10, f, 19950605, 19950614, hfd, hf.f8, hf.f9, hfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19950605
    registered := some 19950614
    fixedDate := some 19950605
    rival := .secured
    rivalDate := some 19951013
    movedAway := some 19950605
    movedBack := some 19950614
    stayedOn := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da34584
