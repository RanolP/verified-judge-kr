import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1984-02-14 선고 83다카2131 (가옥명도)

원문: precedent-kr `민사/대법원/대법원_1984-02-14_83다카2131.md` (sha256 `6b6a7b81b37b7289…`).
문장 대장: `docs/lease3/ledger/83다카2131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C83DaKa2131

namespace I1

/-!
## 쟁점 83다카2131-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s25] 원문: "위 피고들은 망 김 학근의 소송수계인인 원고들에 대하여 임대차의 효력으로써 대항할 수 없음이"

이 판결이 스스로 세운 법리로 증명함: preact_provisional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "위 건물의 당시 소유자와 채권적 전세계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s23] 원문: "위 건물의 당시 소유자와 채권적 전세계약을 체결하고" -/
  f2 : w.lessor = .owner
  /-- [s23] 원문: "1981.12.15 위 가등기에 기한 본등기를 마친 사실" -/
  f3 : w.rival = .transferee
  /-- [s23] 원문: "1981.12.15 위 가등기에 기한 본등기를 마친 사실" -/
  f4 : w.rivalDate = some 19811215
  /-- [s23] 원문: "1980.8.19 소유권이전청구권보전의 가등기를 마친후 1981.12.15 위 가등기에 기한 본등기를 마친 사실" -/
  f5 : w.provisionalDate = some 19800819

theorem holding (w : World) (hf : Findings w) : ¬ Opposable w := by
  intro ⟨⟨_, _, _, _, _, hp⟩, _⟩
  exact absurd (hp (Or.inl hf.f3) 19800819 hf.f5) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivalDate := some 19811215
    provisionalDate := some 19800819 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C83DaKa2131
