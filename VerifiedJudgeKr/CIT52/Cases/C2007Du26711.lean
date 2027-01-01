import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-05-27 선고 2007두26711 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두26711.md` (sha256 `7005f2ccb9ab79de…`).
원심: 서울고등법원 2007-12-05 선고 2007누11698, precedent-kr `세무/하급심/서울고등법원_2007-12-05_2007누11698.md` (sha256 `28d1aaf3207356a0…`).
문장 대장: `docs/cit52/ledger/2007두26711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du26711

namespace I2_u2460

/-!
## 쟁점 2007두26711-2-① — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s18] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (circular): 다툰 점은 거래보증금을 지급한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "원고는 국제적 의사소통능력의 개발 및 평가 등을 목적으로 하여 설립된 공익재단법인" -/
  f3 : w.nonprofit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고가 특수관계자인 소외 회사에게 거래보증금으로 100억 원을 지급한 것" -/
  a1 : Related w
  /-- [s17] 원문: "원고가 소외 회사에게 위 거래보증금을 지급한 것이 경제적 합리성이 없는 비정상적인 거래라고 단정할 수 없으며" -/
  a2 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonprofit := true
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I2_u2460

namespace I2_u2461

/-!
## 쟁점 2007두26711-2-② — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s18] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (circular): 다툰 점은 예술품을 설치한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "원고는 국제적 의사소통능력의 개발 및 평가 등을 목적으로 하여 설립된 공익재단법인" -/
  f3 : w.nonprofit = true
  /-- [원심 서울고등법원 2007-12-05 선고 2007누11698 · a106] 원문: "원고는 2000. 5. 31."
  상급심이 수긍함: [s18] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있다" -/
  f4 : w.actDate = 20000531

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "특수관계자인 주식회사 와이비엠에듀케이션" -/
  a1 : Related w
  /-- [s17] 원문: "원고가 이 사건 예술품을 설치한 행위가 특수관계자 사이의 경제적 합리성이 없는 비정상적인 거래라고 단정하기 어렵다" -/
  a2 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonprofit := true
    actDate := 20000531
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I2_u2461

end VJK.CIT52.Cases.C2007Du26711
