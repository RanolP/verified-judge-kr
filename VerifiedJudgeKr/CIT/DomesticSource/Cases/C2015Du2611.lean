import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2016-12-15 선고 2015두2611 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-15_2015두2611.md` (sha256 `b929a3dbc191da6d…`).
문장 대장: `docs/cit93/ledger/2015두2611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2015Du2611

namespace I1

/-!
## 쟁점 2015두2611-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s40] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 과세관청이 명의자가 아닌 그 뒤의 자를 납세의무자로 삼아 처분했다는 문장이 판결 본문에 없다(`taxedAs = .owner`). 종전에 근거로 든 s39의 "원고들 자체가 … 납세의무자에 해당한다"(원심 판단, s40 수긍)은 누가 납세의무자인지에 대한 판단이지 과세관청이 누구에게 과세했는지가 아니다. 이 사실이 없으면 규칙상 명의자가 조약 혜택을 받는 경우를 배제할 수 없다. 귀속 3요건의 판단 전제는 그대로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "「대한민국과 벨지움국 간의 소득에 대한 조세의 이중과세회피 및 탈세방지를 위한 협약」" -/
  f1 : w.claimed = some .belgium
  /-- [s14] 원문: "미국 델라웨어주 법률에 의하여 설립된 유한파트너쉽으로서" -/
  f2 : w.ownerState = some .us ∨ w.ownerState = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "SH는 형식상 주체가 되는 데 그쳤던 점" -/
  a1 : w.nominalLacksControl
  /-- [s38] 원문: "론스타펀드III의 임원이나 그 지배관리하에 있던 국내 자산관리회사의 임원 등이 주도적으로 담당" -/
  a2 : w.otherControls
  /-- [s38] 원문: "오로지 한·벨 조세조약을 적용받아 국내에서 양도소득세를 회피하기 위한 목적에서 비롯된 도관회사" -/
  a3 : w.avoidancePurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .belgium
    ownerState := some .us
    taxedAs := .owner
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2015Du2611
