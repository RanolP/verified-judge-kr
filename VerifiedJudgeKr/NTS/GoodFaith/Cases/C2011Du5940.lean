import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2013-12-26 선고 2011두5940 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두5940.md` (sha256 `d635338aa497480c…`).
문장 대장: `docs/nts15/ledger/2011두5940.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2011Du5940

namespace I1

/-!
## 쟁점 2011두5940-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s29] 원문: "신뢰를 부여하였다고 볼 수 없다"

**미증명** (other): [순환-B] 회신이 이 사건 합병까지 포괄하는 견해인지가 다툼이다. s26의 법리(중요한 사실관계를 드러내지 않은 질의)를 쓰려면 빠진 사정이 "중요"하다는 판단이 필요한데 따로 말한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "그 질의 내용에 위 흡수합병의 경위나 목적에 대해서는 아무런 설명이 없었고" -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "존속법인에 대한 등록세 중과 처분을 하지 않을 것이라는 정당한 기대를 가지게 하는 신뢰를 부여하였다고 볼 수 없다" -/
  a1 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두5940-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s30] 원문: "비과세 관행이 존재한다고 볼 것도 아니라고"

이 판결이 스스로 세운 법리로 증명함: statement_not_practice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "행정자치부는 2007. 3. 8.경 위 질의에 대하여" -/
  f1 : w.practiceGrounds = [.statement]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_statement_only w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C2011Du5940
