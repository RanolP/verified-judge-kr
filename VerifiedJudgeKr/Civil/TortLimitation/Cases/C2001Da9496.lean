import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2001-09-04 선고 2001다9496 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2001-09-04_2001다9496.md` (sha256 `9a12eebef4190f0a…`).
문장 대장: `docs/tort766/ledger/2001다9496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2001Da9496

namespace I1

/-!
## 쟁점 2001다9496-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s10] 원문: "그 배상청구권의 3년 소멸시효가 완성되었다고 보기는 어렵다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: life_overrun
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1999. 4. 15. 그로 인하여 추가로 발생한 향후치료비, 보조구비 및 개호비 손해의 배상을 구하는 이 사건 소송을 제기한 사실" -/
  f1 : w.claimDate = some 19990415
  /-- [s9] 원문: "위 승용차를 운전하다가 그 당시 35세 1월 남짓된 원고에게 중증(重症)의 뇌좌상 등을 입게 한 이 사건 사고를 낸 사실" -/
  f2 : w.basis = .tort
  /-- [s9] 원문: "원고의 여명이 1998. 4. 30.까지로 단축되었다는 사실" -/
  f3 : w.predictedLifeEnd = some 19980430

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "기록상 위 합의 이후에 있어서도 이 사건 소제기일부터 역산하여 3년 이전에 이 사건 후발손해를 예상할 수 있는 사정이 생겼었다고 볼 만한 자료가 없는 이 사건에 있어서" -/
  a1 : ∀ d, w.overrunForeseen d → 19960415 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  refine ⟨19990415, hf.f1, not_done_of_unknown (n := 19960415) (fun e he => ?_) (by decide)⟩
  exact .lifeOverrun _ hf.f3 (Nat.lt_trans he (by decide)) (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19990415
    predictedLifeEnd := some 19980430
    knewOn := fun d => d = 19980430 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2001Da9496
