import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-05-13 선고 2010다12753 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_2010-05-13_2010다12753.md` (sha256 `78a3767f7d55919a…`).
문장 대장: `docs/lease3/ledger/2010다12753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da12753

namespace I1

/-!
## 쟁점 2010다12753-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "임차인인 피고가 그 증액분에 기한 임차권으로 경락인인 원고에게 대항할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: increase_after_encumbrance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임차인인 피고" -/
  f1 : w.leased = true
  /-- [s12] 원문: "경락인인 원고" -/
  f2 : w.rival = .auctionBuyer
  /-- [s12] 원문: "이 사건 임차보증금의 증액시기가 이 사건 건물에 관하여 다수의 압류등기가 마쳐진 후인 이상" -/
  f3 : ∃ i s : Nat, w.raisedOn = some i ∧ w.encumberedOn = some s ∧ s < i

theorem holding (w : World) (hf : Findings w) : IncreaseBar w := by
  obtain ⟨i, s, hi, hs, hlt⟩ := hf.f3
  exact ⟨hf.f2, i, s, hi, hs, hlt⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    raisedOn := some 20050102
    encumberedOn := some 20050101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da12753
