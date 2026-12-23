import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-06-11 선고 84누674 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-06-11_84누674.md` (sha256 `cc9692ff7c9b525c…`).
문장 대장: `docs/nts39/ledger/84누674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu674

namespace I1

/-!
## 쟁점 84누674-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "국세기본법 제41조 소정의 위 소외 회사의 사업양수인으로 볼 수 없다고 판시하였다"

이 판결이 스스로 세운 법리로 증명함: comprehensive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1981.8.4 소외 주식회사 동양건재상사로부터 그 공장부지와 건물 및 기계설비만을 매수하였지" -/
  f1 : w.transferDate = 19810804

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 이외에 위 소외회사의 인적, 물적 권리의무를 포괄적으로 인수한 바는 없는 사실이 인정되므로" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19810804 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu674
