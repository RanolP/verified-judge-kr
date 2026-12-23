import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2001-01-19 선고 2000다11836 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2001-01-19_2000다11836.md` (sha256 `a1231318775e6e3c…`).
문장 대장: `docs/tort766/ledger/2000다11836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2000Da11836

namespace I1

/-!
## 쟁점 2000다11836-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 보험자가 시효 소멸을 전제로 낸 청구를 배척한 사건이다. 판결문에는 피해자(피고)가 재판상 청구 등으로 권리를 행사한 날을 말하는 문장이 없다(법정대리인이 원고 회사에 손해배상을 '요구하게 된 사실'은 있으나 날짜가 없고 재판 밖의 요구다). claimDate가 없어 ¬ ShortLapsed w를 끌어낼 수 없다. 안 날이 1998. 1. 1. 이후라는 판단에서 2001. 1. 1. 현재 단기 기간이 지나지 않았다는 것만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "1998년 1월경에 비로소 피고의 좌족부 변형에 따른 후유장해의 잔존 및 그 정도 등을 가늠할 수 있게 현실화됨으로써 그때서야 피고의 법정대리인인 위 소외인도 위와 같이 현실화된 손해를 구체적으로 알게 되었다고 봄이 상당하여" -/
  a1 : ∀ k, w.knewOn k → 19980101 ≤ k
  /-- [s8] 원문: "피고의 이 사건 손해배상청구권의 소멸시효의 기산점은 위 1998년 1월경이라는 이유로" -/
  a2 : ∃ k, w.knewOn k ∧ 19980101 ≤ k ∧ k ≤ 19980131

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ ShortRunOut w 20010101 := by
  intro ⟨_, k, hk, hlt⟩
  exact absurd (addYears_lt_of_le (ha.a1 k hk) hlt) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19980115 }

theorem consistent : Assessments model := by
  refine ⟨?_, ⟨19980115, rfl, by decide, by decide⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2000Da11836
