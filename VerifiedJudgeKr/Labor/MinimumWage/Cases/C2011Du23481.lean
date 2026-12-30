import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2014-12-11 선고 2011두23481 (이행강제금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-12-11_2011두23481.md` (sha256 `2326f3a98cbf6797…`).
문장 대장: `docs/minwage6/ledger/2011두23481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2011Du23481

namespace I1

/-!
## 쟁점 2011두23481-1 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s19] 원문: "최저임금법을 적용하거나 그 밖에 소외 1, 소외 2와 같은 근로조건으로 원고에 소속되어 근무한 다른 택시운전근로자들의 임금을 참조하는 등으로"

**미증명** (rule_gap): 규칙에 최저임금법의 적용 대상(제3조)과 근로하지 못한 부당승무정지기간의 임금 상당액 산정에 관한 목표가 없다. 고정적인 급여가 없었다는 사실(s19)은 있으나 승무정지 기간과 사업장의 지역 구분이 판결문에 없어 특례조항이 적용되는지(초과운송수입금이 빠지는지)를 알 수 없으므로 w.wage = some (.parts [])로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "택시운전업무에 종사한 근로자의 지위에 있으므로" -/
  f1 : w.taxi = some true
  /-- [s19] 원문: "운송수입금 중 일정한 금액의 사납금을 공제한 잔액을 개인수입으로 자신들에게 직접 귀속시켜 왔고" -/
  f2 : w.fixedQuota = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "임금을 목적으로 원고와 사용종속관계 아래에서 택시운전업무에 종사한 근로자의 지위에 있으므로" -/
  a1 : w.worker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    fixedQuota := some true
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2011Du23481
