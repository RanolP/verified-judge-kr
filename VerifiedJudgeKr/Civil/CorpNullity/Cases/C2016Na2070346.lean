import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2017-03-14 선고 2016나2070346 (공탁금출급청구권확인청구의소)

원문: precedent-kr `민사/하급심/서울고등법원_2017-03-14_2016나2070346.md` (sha256 `b9c9e8defc93e939…`).
문장 대장: `docs/corpnull429/ledger/2016나2070346.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2016Na2070346

namespace I1

/-!
## 쟁점 2016나2070346-1 — hold-out(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자보다 앞선다
[s51] 원문: "그 이후에 소외 1 회사에 송달된 피고 2 회사의 위 가압류결정, 피고 3 대한민국의 채권압류는 원고들에 대하여 이 사건 주식에 대하여는 그 효력을 주장할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s50] 원문: "소외 1 회사는 2010. 11. 30. 원고들에게 확정일자 있는 증서에 의해 이 사건 주식의 양도담보설정을 승낙한 사실" -/
  f1 : w.perfectedOn = some 20101130
  /-- [s50] 원문: "가압류결정(인천지방법원 2012카합1965)이 2012. 11. 12. 소외 1 회사에 송달된 사실" -/
  f2 : w.rivalOn = some 20121112
  /-- [s50] 원문: "소외 1 회사의 주권이 발생되지 않은 사실" -/
  f3 : w.certIssued = some false

theorem holding (w : World) (hf : Findings w) : Prior w := by
  exact ⟨hf.f3, _, hf.f1, Or.inr ⟨_, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    perfectedOn := some 20101130
    rivalOn := some 20121112
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016나2070346-2 — hold-out(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s52] 원문: "원고들은 위 피고들에 대한 관계에서 이 사건 주식에 대한 실질적인 주주라고 할 것이므로, 그 이익배당청구권도 원고들에게 귀속되었다고 할 것이다"

**미증명** (rule_conflict): 법원은 본점 비치 주주명부에 적혀 있지 않은 양도담보권자에게 이익배당청구권이 귀속된다고 했다(s41, s46, s52). 규칙(MayExercise)은 명부에 없으면 명의개서 청구가 부당하게 거절·지연된 때에만 행사를 인정한다. 판결문에는 청구나 거절이 있었다는 말이 없어, 그런 일이 없었다고 보면 규칙은 반대 결론을 낸다(그 점이 적혀 있지 않아 반대 결론을 정식으로 증명한 것은 아니다). 전원합의체 2015다248342(2017. 3. 23.) 직전의 판결이고, 회사가 이미 공탁한 배당금을 두고 양수인과 압류채권자가 다툰 사건이라 회사에 대한 행사와 제3자와의 사이의 귀속을 규칙이 나누지 못한 데서 온 차이이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "소외 1 회사가 본점에 비치하고 있는 주주명부에는 이 사건 주식에 대한 주주는 피고 1로 기재되어 있을 뿐 원고들 명의로 기재되어 있지 아니하고" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2016Na2070346
