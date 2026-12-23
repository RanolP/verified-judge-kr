import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-05-08 선고 2001다14733 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-05-08_2001다14733.md` (sha256 `005cd33c56c40810…`).
문장 대장: `docs/lease3/ledger/2001다14733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da14733

namespace I1

/-!
## 쟁점 2001다14733-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "피고를 소액임차인으로 보호할 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: small_abuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1997. 12. 20. 위 소외인과 이 사건 주택 중 방 1칸에 관하여 임대차보증금을 소액임차인에 해당하는 1,500만 원으로 정하여 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 주택 중 방 1칸에 관하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임대차보증금을 소액임차인에 해당하는 1,500만 원으로 정하여" -/
  f3 : w.deposit = some 15000000
  /-- [s9] 원문: "1997. 12. 27. 전입신고를 마치고" -/
  f4 : w.registered = some 19971227
  /-- [s9] 원문: "위 소외인 소유의 이 사건 주택" -/
  f5 : w.lessor = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 주된 목적이 주택을 사용 수익하려는 것에 있는 것이 아니고, 소액임차인으로 보호받아 선순위 담보권자에 우선하여 채권을 회수하려는 데에 있었던 경우라고 할 것이므로" -/
  a1 : w.abusive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SmallDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 15000000
    registered := some 19971227
    abusive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da14733
