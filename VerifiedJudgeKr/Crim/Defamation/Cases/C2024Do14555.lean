import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2025-05-29 선고 2024도14555 (명예훼손·모욕)

원문: precedent-kr `형사/대법원/대법원_2025-05-29_2024도14555.md` (sha256 `82f18cd57668cc5e…`).
문장 대장: `docs/defamation/ledger/2024도14555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2024Do14555

namespace I1

/-!
## 쟁점 2024도14555-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s33] 원문: "결국 공소사실에 기재된 내용의 주요 부분은 ‘진실한 사실’에 해당하고, 피고인들의 주요한 동기와 목적이 공공의 이익을 위한 것임이 인정되는 이상, 형법 제310조에 따라 위법성이 조각된다고 볼 여지가 크다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조(진실·공익) 판단만으로 닫힌다. 결론은 '위법성이 조각된다고 볼 여지가 크다'는 파기환송이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "글의 중요한 부분이 ‘진실한 사실’에 해당한다" -/
  a1 : w.mainPartTrue
  /-- [s30] 원문: "공익성도 충분히 인정된다" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024도14555-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s48] 원문: "이와 같은 사정에다가 앞서 본 피고인과 피해자의 관계, 피고인이 글을 게시한 이후의 정황, 작성한 글의 전체적 맥락 안에서 위와 같은 표현들이 가지는 의미와 그 비중, 인격권으로서 명예의 보호와 표현의 자유보장의 조화와 균형 등을 아울러 고려하면, 검사가 모욕에 해당한다고 특정한 ‘미쳤구나.’와 ‘당신에겐 회장이란 말 쓰기도 부끄럽습니다.’라는 표현은 피해자에 대한 부정적·비판적 의견이나 감정이 담긴 경미한 수준의 추상적 표현 또는 피해자를 대상으로 하는 무례한 표현에 해당할 뿐 피해자의 외부적 명예를 침해할 만한 표현이라고 단정하기 어렵다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '모욕' 해당 여부 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s48] 원문: "피해자의 외부적 명예를 침해할 만한 표현이라고 단정하기 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2024Do14555
