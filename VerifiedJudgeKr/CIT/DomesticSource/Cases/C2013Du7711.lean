import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2015-03-26 선고 2013두7711 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-26_2013두7711.md` (sha256 `fd2114c8312c6739…`).
문장 대장: `docs/cit93/ledger/2013두7711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2013Du7711

namespace I1

/-!
## 쟁점 2013두7711-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게"

**미증명** (rule_gap): 실질귀속자는 TMW이고 5% 세율은 배척되지만, 투과과세 단체는 구성원이 독일에서 납세의무를 지는 범위에서 15% 제한세율을 받을 수 있다(s17-18). 규칙은 구성원 비율별 일부 적용과 세율 단계를 표현하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "7차례에 걸쳐" -/
  f1 : w.asserted = .dividend
  /-- [s19] 원문: "TMW는 독일의 법인세법에 따른 법인세 납세의무가 없고" -/
  f2 : w.claimed = some .germany

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .germany }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2013Du7711
