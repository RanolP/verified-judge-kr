import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-02-25 선고 99도4757 (출판물에의한명예훼손(인정된죄명:명예훼손))

원문: precedent-kr `형사/대법원/대법원_2000-02-25_99도4757.md` (sha256 `a92a142c06e0186c…`).
문장 대장: `docs/defamation/ledger/99도4757.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do4757

namespace I1

/-!
## 쟁점 99도4757-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s137] 원문: "결국 원심이 피고인들의 표현행위 전부에 대하여 이를 유죄로 인정한 것은 형법 제307조 제2항의 허위사실 적시에 의한 명예훼손죄에 대한 법리를 오해하였거나, 증거 없이 범죄사실을 인정한 위법이 있다 할 것이고, 이 점을 지적하는 취지의 피고인들의 상고 논지는 각 이유가 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 여부 판단만으로 닫힌다. 유인물 배포 사실은 그 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s92] 원문: "입증되었다고 볼 수 없다" -/
  a1 : ¬ w.falsityProven
  /-- [s109] 원문: "허위라고 단정짓기에는 검사의 입증이 아무래도 부족하다고 생각된다" -/
  a2 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99도4757-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s121] 원문: "앞서 본 바에 의하면, 이 역시 총장직선제 폐지와 공소외 1을 제6대 총장으로 선출하는 과정에서 법인 이사들이 취한 태도에 대한 사실 적시를 전제로 하는 혼합의견이고, 그 전제되는 사실들이 허위사실의 적시라고 단정할 수 없음은 앞서 본 바와 같다."

**미증명** (rule_gap): [판단만으로 닫힘] 혼합의견 전제 사실의 허위 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s121] 원문: "그 전제되는 사실들이 허위사실의 적시라고 단정할 수 없음은" -/
  a1 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99도4757-3 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s137] 원문: "결국 원심이 피고인들의 표현행위 전부에 대하여 이를 유죄로 인정한 것은 형법 제307조 제2항의 허위사실 적시에 의한 명예훼손죄에 대한 법리를 오해하였거나, 증거 없이 범죄사실을 인정한 위법이 있다 할 것이고, 이 점을 지적하는 취지의 피고인들의 상고 논지는 각 이유가 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 여부 판단만으로 닫힌다. 방송 인터뷰 사실은 그 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s133] 원문: "그것이 허위 사실을 적시한 것이라고 단정할 수 없다" -/
  a1 : ¬ w.falsityProven
  /-- [s136] 원문: "객관적인 사실에 부합한다고 볼 수 있다" -/
  a2 : w.mainPartTrue

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False
    mainPartTrue := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.DefamationLedger.Cases.C99Do4757
