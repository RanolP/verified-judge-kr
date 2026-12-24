import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-02-11 선고 99도3048 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2000-02-11_99도3048.md` (sha256 `b9a10e8affc728d8…`).
문장 대장: `docs/defamation/ledger/99도3048.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do3048

namespace I1

/-!
## 쟁점 99도3048-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s10] 원문: "위와 같은 법리에 비추어 볼 때, 원심이 피고인이 작성하여 우송 또는 교부한 이 사건 유인물은 컴퓨터 워드프로세서로 작성되고 프린트된 A4용지 7쪽 분량의 인쇄물로서 보통편지봉투에 넣어 우송될 수 있을 정도에 불과한 것으로, 그 외관이나 형식 및 그 작성경위 등에 비추어 볼 때, 그것이 등록된 간행물과 동일한 정도의 높은 전파성, 신뢰성, 보존가능성 등을 가지고 사실상 유통·통용될 수 있는 출판물이라고 보기 어렵다고 판단한 것은 정당한 것으로 수긍이 되고, 거기에 상고이유로 주장하는 바와 같은 출판물에의한명예훼손죄에 있어서 출판물에 관한 법리오해의 위법이 있다고 할 수 없다."

이 판결이 스스로 세운 법리로 증명함: press_publication
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "컴퓨터 워드프로세서로 작성되고 프린트된 A4용지 7쪽 분량의 인쇄물로서" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "사실상 유통·통용될 수 있는 출판물이라고 보기 어렵다" -/
  a1 : ¬ w.circulable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G309Fact w ∧ ¬ G309False w := by
  simp [G309Fact, PressMedium, PressLink, Aim, Core, Eligible, G309False, False_, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    circulable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99도3048-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "위와 같은 법리와 기록에 비추어 살펴보면, 원심이 피고인이 이 사건 유인물에서 피해자를 지칭하면서 언급한 사실들이 비록 세부(細部)에 있어 진실과 약간 차이가 나거나 다소 과장된 표현이 있다 하더라도 피해자에 관하여 언급된 나머지 부분과 마찬가지로 내용 전체의 취지를 살펴볼 때 중요한 부분이 객관적 사실과 합치되고 있어서 이를 허위의 사실이라고 볼 수 없다고 하고, 또한 그 판시와 같은 피고인의 이 사건 유인물 작성경위와 배포의 상대방, 내용 등에 비추어 볼 때 피고인의 행위는 학칙을 위반하며 진행되는 미술사학과 신임교수 임용절차의 부당함을 지적하고 관계자에게 이를 알려 그 시정을 구하기 위한 것으로서 공공의 이익을 위한 것이었다고 봄이 타당하다고 판단한 것은 모두 정당한 것으로 수긍이 되고, 거기에 상고이유로 주장하는 바와 같은 명예훼손죄에 있어서 위법성조각사유에 관한 법리오해의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조(진실·공익) 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "중요한 부분이 객관적 사실과 합치되고 있어서" -/
  a1 : w.mainPartTrue
  /-- [s13] 원문: "공공의 이익을 위한 것이었다고 봄이 타당하다" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C99Do3048
