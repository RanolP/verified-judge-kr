import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2013-06-27 선고 2013다23372 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2013-06-27_2013다23372.md` (sha256 `32127b707bb5f55f…`).
원심: 인천지방법원 2013-02-07 선고 2012나8437, precedent-kr `민사/하급심/인천지방법원_2013-02-07_2012나8437.md` (sha256 `9261df391fe956b5…`).
문장 대장: `docs/guar428/ledger/2013다23372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2013Da23372

namespace I1

/-!
## 쟁점 2013다23372-1 — 보정용

법원의 결론: 방식 때문에 무효가 되지 않는다
[s24] 원문: "원심의 위와 같은 사실 인정 및 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (other): 순환. 다툰 점이 차용증에 보증의 의사가 표시되었는지이고 법원의 답이 곧 평가 술어 expresses 하나다. 이를 판단 전제로 받으면 결론을 되풀이하게 되어 받지 않았다. 서면, 자필 서명, 전자적 형태가 아님은 사실에서 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2010. 3. 31. 원고로부터 500만 원을 차용하면서" -/
  f1 : w.madeOn = 20100331
  /-- [s18] 원문: "‘차용증’이라는 제목의 문서를 작성하여 교부하였다" -/
  f2 : w.writing = true
  /-- [s20] 원문: "자신의 이름을 직접 기재하여 서명하기에 이른 것이다" -/
  f3 : w.signMark = .self
  /-- [s20] 원문: "위 차용증 중 ‘채무자’란의 소외 회사 명판이 찍힌 자리 옆에 자신의 이름을 직접 기재하여 서명하기에" -/
  f4 : w.electronic = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.writing = true ∧ Signed w ∧ ¬ ElectronicBar w := by
  refine ⟨hf.f2, hf.f3, fun e => ?_⟩
  have h := e.1
  rw [hf.f4] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20100331
    writing := true
    signMark := .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다23372-2 — 보정용

법원의 결론: 최고액 때문에 무효가 되지 않는다(특정되었거나 특정이 필요 없다)
[s25] 원문: "제3조 제1항, 제4조에 관한 법리를 오해하는 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: principal_is_cap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "합계 2,450만 원을 2010. 4. 10.까지 변제하겠다는 내용이 기재된 ‘차용증’이라는 제목의 문서" -/
  f1 : w.principalStated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "위 차용금 등 합계 2,450만 원의 소외 회사 채무를 보증하는 의사로 위 차용증에 서명하였다고 봄이 상당하다" -/
  a1 : ¬ w.openEnded

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Article4Met w := by
  exact Or.inr ⟨ha.a1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    principalStated := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C2013Da23372
