import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-08-25 선고 2020도16897 (모욕)

원문: precedent-kr `형사/대법원/대법원_2022-08-25_2020도16897.md` (sha256 `21ecf061df792438…`).
문장 대장: `docs/defamation/ledger/2020도16897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do16897

namespace I1

/-!
## 쟁점 2020도16897-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s32] 원문: "이러한 원심의 판단에는 모욕죄의 위법성 판단에 관한 법리를 오해한 나머지 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있고, 이를 지적하는 취지의 피고인의 상고이유 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 사회상규 판단('볼 여지가 크다') 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "모욕적 표현에 해당하여 구성요건이 인정된다고 한 원심의 판단은 정당한 것으로 이를 받아들일 수 있다" -/
  a1 : w.insulting
  /-- [s23] 원문: "사회상규에 위배되지 않는 행위로서" -/
  a2 : w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := True
    socialNormOk := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도16897-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s34] 원문: "원심판결 이유를 관련 법리와 기록에 비추어 살펴보면, 이유무죄 부분에 관한 원심의 판단에 상고이유 주장과 같이 심리를 다하지 아니한 채 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 모욕죄의 성립에 관한 법리를 오해한 잘못이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 원심의 '모욕 아님(사실 적시)' 판단 수긍만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구체적인 사실을 적시한 것이어서 모욕죄에서의 모욕에 해당하지 않는다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2020Do16897
