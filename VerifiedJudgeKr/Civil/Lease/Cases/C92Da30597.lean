import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1992-10-13 선고 92다30597 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1992-10-13_92다30597.md` (sha256 `4f3fa430f2a6d7a4…`).
문장 대장: `docs/lease3/ledger/92다30597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C92Da30597

namespace I1

/-!
## 쟁점 92다30597-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "확정일자를 부여받은 날짜가 가압류일자보다 늦은 이 사건의 경우에는 가압류채권자가 선순위라고 볼 수밖에 없다 할 것이므로, 원고의 가압류채권과 피고의 임차보증금채권은 각 채권액에 비례하여 평등하게 배당되어야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: equal_with_prior_attacher
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1989.3.7. 위 부동산에 관하여 임차보증금을 1,800만 원으로 한 주택임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "위 부동산에 관하여 임차보증금을 1,800만 원으로 한 주택임대차계약을 체결하고" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "임차보증금을 1,800만 원으로 한 주택임대차계약" -/
  f3 : w.deposit = some 18000000
  /-- [s8] 원문: "1989.3.7. 위 부동산에 관하여 임차보증금을 1,800만 원으로 한 주택임대차계약을 체결하고 같은 해 3.19. 이를 인도받아" -/
  f4 : w.delivered = some 19890319
  /-- [s8] 원문: "1990.7.10. 위 임대차계약증서상에 확정일자를 부여받은 사실" -/
  f5 : w.fixedDate = some 19900710
  /-- [s8] 원문: "원고가 소외인에 대한 금 3,000만 원 채권에 기하여 동 소외인 소유의 이 사건 부동산에 대한 가압류신청을 하여 1989.5.11. 가압류결정이 내려지고 같은 해 5.15. 그 기입등기가 마쳐졌으며" -/
  f6 : w.rival = .creditor
  /-- [s8] 원문: "1989.5.11. 가압류결정이 내려지고 같은 해 5.15. 그 기입등기가 마쳐졌으며" -/
  f7 : w.rivalDate = some 19890515
  /-- [s8] 원문: "같은 해 3.19. 이를 인도받아 주민등록을 마친 후 1990.7.10. 위 임대차계약증서상에 확정일자를 부여받은 사실" -/
  f8 : ∃ y : Nat, w.registered = some y ∧ y ≤ 19900710
  /-- [s8] 원문: "이 사건 부동산에 대한 가압류신청을 하여 1989.5.11. 가압류결정이 내려지고 같은 해 5.15. 그 기입등기가 마쳐졌으며" -/
  f9 : w.rivalAttaches = true

theorem holding (w : World) (hf : Findings w) : ¬ Priority w ∧ EqualWithAttacher w := by
  refine ⟨not_priority_of_fixed_late w 19890515 19900710 (Or.inr hf.f6) hf.f7 hf.f5 (by decide), hf.f6, hf.f9, ?_, 19890515, 19900710, hf.f7, hf.f5, by decide⟩
  obtain ⟨y, hy, _⟩ := hf.f8
  exact ⟨max 19890319 y, 19890319, y, hf.f4, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 18000000
    delivered := some 19890319
    fixedDate := some 19900710
    rival := .creditor
    rivalDate := some 19890515
    registered := some 19890319
    rivalAttaches := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C92Da30597
