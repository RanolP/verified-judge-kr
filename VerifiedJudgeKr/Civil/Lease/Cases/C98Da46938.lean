import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-03-23 선고 98다46938 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1999-03-23_98다46938.md` (sha256 `eeb8af5f59a2e761…`).
문장 대장: `docs/lease3/ledger/98다46938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da46938

namespace I1

/-!
## 쟁점 98다46938-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s9] 원문: "그 전날인 같은 달 24. 근저당권설정등기를 마친 원고보다 후순위의 권리자라고 판단하였는바, 관련 증거를 기록과 대조하여 검토하여 보면 원심의 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 같은 달 19. 소외인으로부터 이 사건 아파트를 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 아파트를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "원고가 1996. 9. 24. 소외인 소유의 이 사건 아파트에 대하여 판시 근저당권설정등기를 마친 사실과 피고가 같은 달 19. 소외인으로부터 이 사건 아파트를 임차하여 그 임대차계약서에 확정일자를 갖추고 그 아파트를 인도받은 다음 위 근저당권설정등기일과 같은 날인 같은 달 24. 전입신고를 마친 사실" -/
  f3 : w.registered = some 19960924
  /-- [s9] 원문: "원고가 1996. 9. 24. 소외인 소유의 이 사건 아파트에 대하여 판시 근저당권설정등기를 마친 사실" -/
  f4 : w.rival = .secured
  /-- [s9] 원문: "원고가 1996. 9. 24. 소외인 소유의 이 사건 아파트에 대하여 판시 근저당권설정등기를 마친 사실" -/
  f5 : w.rivalDate = some 19960924

theorem holding (w : World) (hf : Findings w) : ¬ Priority w := by
  exact not_priority_of_not_effective w 19960924 (Or.inl hf.f4) hf.f5
    (not_effective_of_registered_late w 19960924 19960924 hf.f3 (Nat.le_refl _))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19960924
    rival := .secured
    rivalDate := some 19960924 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da46938
