import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-03-15 선고 2017두63887 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-15_2017두63887.md` (sha256 `02d3fcd601c27282…`).
원심: 서울고등법원 2017-09-20 선고 2017누300, precedent-kr `세무/하급심/서울고등법원_2017-09-20_2017누300.md` (sha256 `ef666c15bec03ab0…`).
제1심: 춘천지방법원 2017-02-10 선고 2016구합50820, precedent-kr `세무/하급심/춘천지방법원_2017-02-10_2016구합50820.md` (sha256 `2ccaf5c4cb780741…`).
문장 대장: `docs/cit52/ledger/2017두63887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du63887

namespace I1

/-!
## 쟁점 2017두63887-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s16] 원문: "이 사건 기부행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 것으로서 부당행위계산 부인대상에 해당한다고 단정하기는 어렵다고 할 것이다"

**미증명** (circular): 다툰 점은 지방자치단체에 기부한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 법정기부금에 해당한다는 판단(s24)은 손금산입에 관한 것이고, 기부와 지방자치단체의 자금지원을 하나의 거래로 볼 수 없다는 것도 합리성 판단의 사정으로 든 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 기부행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 것으로서 부당행위계산 부인대상에 해당한다고 단정하기는 어렵다" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du63887
