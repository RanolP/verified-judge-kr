import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-10-27 선고 2011다54709 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-10-27_2011다54709.md` (sha256 `b02452d46bd951f9…`).
문장 대장: `docs/tort766/ledger/2011다54709.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da54709

namespace I1

/-!
## 쟁점 2011다54709-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s23] 원문: "원심이 이 사건 손해배상청구권의 소멸시효가 원고가 불법구금상태로부터 벗어난 때로부터 기산되고"

이 판결이 스스로 세운 법리로 증명함: state_short
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 손해배상청구권은 일반의 불법행위채권으로서" -/
  f1 : w.basis = .tort
  /-- [s11] 원문: "국가에 대한 채권으로서" -/
  f2 : w.debtor = .state
  /-- [s11] 원문: "2009. 6. 5.에 제기되었으므로" -/
  f3 : w.claimDate = some 20090605

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소는 원고가 위 불법구금상태로부터 벗어난 1980. 11. 26.부터 5년이 훨씬 더 경과한" -/
  a1 : w.tortOn 19801126
  /-- [s23] 원문: "원고 주장의 여러 사유가 피고가 소멸시효의 이익을 포기한 것으로 볼 수 없으며" -/
  a2 : ¬ w.waived
  /-- [s23] 원문: "피고의 소멸시효 완성으로 인한 채권 소멸의 주장이 신의성실의 원칙에 반하여 권리남용에 해당한다고 할 수 없다고 판단한 것은 정당하다" -/
  a3 : ¬ w.obstructed ∧ ¬ w.grosslyUnfair ∧ ∀ d, ¬ w.barLiftedOn d ∧ ¬ w.trustGivenOn d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ ¬ w.waived ∧ NoBarGround w := by
  refine ⟨?_, ha.a2, ha.a3⟩
  refine lapsed_of_long w (long_lapsed_intro w 19801126 20090605 hf.f1 ha.a1 hf.f3 ?_)
  rw [longYears_of_public_debtor w (by simp [hf.f2])]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20090605
    tortOn := fun d => d = 19801126 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2011Da54709
