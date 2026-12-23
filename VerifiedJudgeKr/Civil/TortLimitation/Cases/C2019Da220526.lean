import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-03-26 선고 2019다220526 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2020-03-26_2019다220526.md` (sha256 `255a76251b3ef120…`).
문장 대장: `docs/tort766/ledger/2019다220526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da220526

namespace I4

/-!
## 쟁점 2019다220526-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s34] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 단기소멸시효의 기산점 등에 관한 법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 소는 2012. 8. 22. 제기되었다" -/
  f1 : w.claimDate = some 20120822
  /-- [s32] 원문: "피고 소속 공무원들의 위법한 직무집행으로 인하여 사망한 망 소외 1과 그 유족인 망 소외 2, 망 소외 3, 원고가 입은 정신적 손해에 대한 배상을 구하는 이 사건 소" -/
  f2 : w.basis = .tort
  /-- [s30] 원문: "2009. 8. 18. 망 소외 1을 보도연맹 사건 관련 희생자로 확인하는 진실규명결정을 하였다" -/
  f3 : w.truthFindingDate = some 20090818

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "손해 발생 및 가해자를 안 날은 이 사건 진실규명결정일인 2009. 8. 18.이 아니라 그 진실규명결정통지서를 송달받은 2009. 9. 11.이고" -/
  a1 : ∀ k, w.knewOn k → 20090911 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 20120822 hf.f1 (fun k hk => ?_)
  have h : (20090911 : Nat) ≤ k := ha.a1 k hk
  show (20120822 : Nat) ≤ k + 3 * 10000
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20120822
    truthFindingDate := some 20090818
    knewOn := fun d => d = 20090911 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2019Da220526
