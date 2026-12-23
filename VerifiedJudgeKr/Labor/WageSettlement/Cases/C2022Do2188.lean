import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2022-05-26 선고 2022도2188 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2022-05-26_2022도2188.md` (sha256 `5df7389be1549d63…`).
문장 대장: `docs/wage36/ledger/2022도2188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2022Do2188

namespace I1

/-!
## 쟁점 2022도2188-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s21] 원문: "피고인에게 근로기준법 위반의 고의가 있었다고 인정된다"

**미증명** (no_facts): 14일 이내 미지급(NonPayment)을 인정한 구절이 없다. 퇴직일(2020. 5. 31.)과 '퇴직일로부터 14일 이내에 지급하지 않았다'는 것은 공소사실 요지(s9)에만 있고, 법원은 지급을 거절했다는 것(s28)만 인정했을 뿐 언제까지 지급하지 않았는지 적지 않았다. 피고인이 사용자라는 점도 공소사실 요지(s8)와 파기된 원심 판단 소개(s11 '사용자인 피고인')에만 나와 Employer w의 전제로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s17] 원문: "공소외 1 등이 퇴사한 달" -/
  f2 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "공소외 1 등이 임금을 목적으로 종속적인 관계에서 사용자인 피고인에게 근로를 제공한 근로자에 해당하기는 하지만" -/
  a1 : w.worker
  /-- [s27] 원문: "그들에게 2020. 5. 근무로 인한 급여를 지급할 의무를 부담하므로" -/
  a2 : w.owed
  /-- [s21] 원문: "2020. 5.분 임금 지급의무의 존부와 범위에 관하여 다툴 만한 근거가 없는 이상" -/
  a3 : ¬ w.disputable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.worker ∧ Terminated w ∧ w.owed := by
  refine ⟨ha.a1, ?_, ha.a2⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    worker := True
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2022Do2188
