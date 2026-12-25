import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 1993-05-19 선고 92구27821 (방위세부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_1993-05-19_92구27821.md` (sha256 `a56f9cb986174cbd…`).
문장 대장: `docs/pit_onehouse/ledger/92구27821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Gu27821

namespace I1

/-!
## 쟁점 92구27821-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s12] 원문: "양도소득세의 비과세대상인 1세대 1주택에 부수되는 토지에 해당한다고 보아야 할 것이어서"

**미증명** (no_facts): 법원은 쟁점 대지가 1세대1주택의 부수토지인지(제2건물이 별도 주택인지)만 판단했다. 양도일을 인정한 구절이 없고(1990.12.8.은 협의취득 원인 소유권이전등기일), 세대에 다른 주택이 없다는 구절, 보유기간의 끝(양도일)을 정할 수 없어 Single·PeriodOk·RemnantOk를 끌어낼 수 없다. 취득·거주는 s11이 적었다(1977. 1. 1.경부터 대지 소유, 그 대지의 제1건물에서 거주). 제1건물 부지가 비과세대상이라는 것은 피고가 본 내용으로만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "위 (주소 2 생략) 대지를 양도소득세의 과세대상으로 삼아" -/
  f3 : w.subject = .land
  /-- [s8] 원문: "서울특별시에 협의취득을 원인으로 한 소유권이전등기를 경료하여 주고" -/
  f4 : w.expropriated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "제1건물의 효용과 편익을 위한 부대시설로서 전체로서 일괄하여 하나의 주거용건물의 일부라고 보아야 할 것이고, 따라서 그 부지인 위 (주소 2 생략) 대지는 위 주거용건물의 부지로서" -/
  a1 : w.appurtenant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .land
    expropriated := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Gu27821
