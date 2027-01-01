import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2017-08-29 선고 2017다212194 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2017-08-29_2017다212194.md` (sha256 `0b8c028d90555c96…`).
문장 대장: `docs/lease3/ledger/2017다212194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2017Da212194

namespace I1

/-!
## 쟁점 2017다212194-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s28] 원문: "원고들은 이 사건 주택과 대지의 경락에 따른 배당금에 대하여 피고에 우선하여 변제받을 권리가 있다"

이 판결이 스스로 세운 법리로 증명함: deposit_not_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 주택 101호를 임차보증금 6,500만 원, 임대차기간은 인도일부터 2014. 8. 15.(24개월)까지로 정하여 임차하였는데" -/
  f1 : w.leased = true
  /-- [s14] 원문: "3층 단독주택(이하 ‘이 사건 주택’이라 한다)의 소유자 소외 1로부터 이 사건 주택 101호를" -/
  f2 : w.premises = .dwelling
  /-- [s14] 원문: "소유자 소외 1로부터" -/
  f3 : w.lessor = .owner
  /-- [s14] 원문: "임차보증금 6,500만 원" -/
  f4 : w.deposit = some 65000000
  /-- [s16] 원문: "원고들은 2012. 7. 16. 이 사건 주택 101호로 전입신고를 마치고" -/
  f5 : w.registered = some 20120716
  /-- [s16] 원문: "원고들은 2012. 7. 16. 이 사건 주택 101호로 전입신고를 마치고 확정일자를 받은 다음" -/
  f6 : w.fixedDate = some 20120716
  /-- [s20] 원문: "전세금 6,500만 원의 전세권설정등기를 마쳤다" -/
  f7 : w.rival = .secured
  /-- [s20] 원문: "2012. 8. 2. 이 사건 주택에 관해서 전세금 6,500만 원의 전세권설정등기를 마쳤다" -/
  f8 : w.rivalDate = some 20120802
  /-- [s19] 원문: "원고 2는 2012. 8. 17. 이 사건 아파트의 임차보증금을 반환받아 같은 날 소외 1에게 이 사건 임대차계약에 따른 나머지 임차보증금 6,000만 원을 지급하고" -/
  f9 : w.balancePaid = some 20120817

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "늦어도 2012. 7. 17.에는 이 사건 주택 101호를 인도받았다고 보아야 한다" -/
  a1 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 20120717

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriRequisites w ∧ PaidLate w := by
  obtain ⟨x, hx, hle⟩ := ha.a1
  have he : EffectiveBefore w 20120802 :=
    effective_intro w 20120802 x 20120716 hx hf.f5 (by omega) (by decide)
  exact ⟨⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inr ⟨Or.inl hf.f7, 20120802, hf.f8, ⟨he, 20120716, hf.f6, by decide⟩, fun _ => by decide⟩⟩,
    20120817, 20120802, hf.f9, hf.f8, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 65000000
    delivered := some 20120717
    registered := some 20120716
    fixedDate := some 20120716
    rival := .secured
    rivalDate := some 20120802
    balancePaid := some 20120817 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2017Da212194
