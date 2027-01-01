import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2001-09-14 선고 99다42797 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_2001-09-14_99다42797.md` (sha256 `7bb6d1410d5e5cfc…`).
문장 대장: `docs/tort766/ledger/99다42797.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C99Da42797

namespace I1

/-!
## 쟁점 99다42797-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "이 사건 소는 그 시점을 기준으로 따져 보더라도 3년 내에 제기되었음이 역수상 명백하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1997. 9. 27. 그에 따른 추가손해의 배상을 구하는 이 사건 소송을 제기한 사실" -/
  f1 : w.claimDate = some 19970927
  /-- [s20] 원문: "종전의 여명기간이 지난 1997. 9. 25.부터" -/
  f3 : w.predictedLifeEnd = some 19970924

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 사고시를 기준으로 4년 여가 경과한 후부터 점차 의식을 회복하는 등 원고의 증상이 호전되기 시작하였다는 것이므로 특별한 사정이 없는 한 적어도 그 이전에는 이 사건 후발손해가 발생하리라는 사정이 판명될 수 없었다고 볼 것인즉" -/
  a1 : ∀ d, w.overrunForeseen d → 19960924 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  refine ⟨19970927, hf.f1, not_done_of_unknown (n := 19960924) (fun e he => ?_) (by decide)⟩
  exact .lifeOverrun _ hf.f3 (Nat.lt_trans he (by decide)) (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19970927
    predictedLifeEnd := some 19970924
    overrunForeseen := fun d => 19961001 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨fun d h => Nat.le_trans (by decide) h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C99Da42797
