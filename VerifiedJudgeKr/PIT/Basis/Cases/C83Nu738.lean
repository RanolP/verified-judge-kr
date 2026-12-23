import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-03-27 선고 83누738 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-27_83누738.md` (sha256 `b5c82ea69337cc7d…`).
문장 대장: `docs/pit96/ledger/83누738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C83Nu738

namespace I1

/-!
## 쟁점 83누738-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s19] 원문: "이를 .초과하는 부분은 위법하여 취소를 면할 수 없다고 판단하였는바 위와 같은 원심의 판단은 정당하고 논지는 이유없다"

**미증명** (vocab_gap): Unlawful w(혼합)는 OldActualEra w ∧ DecHas w 9698 19800101, 곧 1980~1982년 양도분임이 있어야 한다. 판결문에는 양도일이 없고, 적용 법령을 '소득세법(1982.12.21자 개정전)', '소득세법시행령(1982.12.31자 개정전)'이라고 개정 날짜로만 적어 공포번호가 없다. lawBefore·decreeBefore는 판결문이 적은 공포번호를 받는 어휘여서 날짜만 적힌 표기를 옮길 수 없다(1982.12.21. 개정이 법률 제3576호, 1982.12.31. 개정이 대통령령 제10977호라는 것은 판결문 밖의 지식이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [s17] 원문: "소득세법시행령 제170조 제1항 단서의 규정에 따른 이른바 지가지수 환산가액으로 각 평가하여 그 양도차익을 계산하였음" -/
  f2 : w.assessed = .mixed
  /-- [s15] 원문: "원고가 원판시 부동산을 주식회사 신세계백화점에 양도하였고" -/
  f3 : w.transferredTo = .corporation
  /-- [s15] 원문: "원판시 부동산" -/
  f4 : w.asset = .realty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .mixed
    transferredTo := .corporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C83Nu738
