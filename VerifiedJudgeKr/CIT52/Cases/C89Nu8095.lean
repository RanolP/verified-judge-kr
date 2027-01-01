import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-05-11 선고 89누8095 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-11_89누8095.md` (sha256 `258b708c2dba963e…`).
문장 대장: `docs/cit52/ledger/89누8095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C89Nu8095

namespace I1

/-!
## 쟁점 89누8095-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s27] 원문: "원고의 위 삼화실업에 대한 외상매출금회수가 경제적 합리성을 무시한 부당행위 계산에 해당한다고 할 수 없으므로"

**미증명** (circular): 다툰 점은 외상매출금 회수를 늦춘 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 원심은 제9호의 이익 분여에는 일응 해당한다고 했으므로(s27) 합리성 말고 결론을 세울 다른 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s25] 원문: "위 삼화실업에 대한 외상매출금 회수를 지연시킨 것" -/
  f3 : w.form = .nonCollection

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "거래처의 효율적인 관리를 통한 매출물량의 확대를 기하고자 하는 경제적 합리성에 따른 것으로 보아야 할 것" -/
  a1 : w.rational
  /-- [s27] 원문: "위 조항 제9호 소정의 이익분여의 경우에는 일응 해당한다고 할 것이지만" -/
  a2 : w.benefitConferred

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .nonCollection
    rational := True
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C89Nu8095
