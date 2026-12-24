import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1997-07-11 선고 96누17486 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-11_96누17486.md` (sha256 `9a05010c3cff4531…`).
문장 대장: `docs/nts15/ledger/96누17486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C96Nu17486

namespace I1

/-!
## 쟁점 96누17486-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s40] 원문: "신의성실의 원칙이나 소급과세금지 규정에 위배되지 아니한다고 판단하였는바"

**미증명** (other): [순환-B] 지침·답변이 등록대상 아닌 차량에도 미치는지가 다툼이고 그 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "유권해석을 하였으나" -/
  f1 : w.reliedActs = [.guidance, .reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "과세관청의 공적 의사표명이 있었다거나" -/
  a1 : ¬ w.expressesView .guidance
  /-- [s40] 원문: "과세관청의 공적 의사표명이 있었다거나" -/
  a2 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.guidance, .reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누17486-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s40] 원문: "비과세 관행이 성립되어 있었다고 볼 수 없고"

**미증명** (other): [순환-B] 지침이 리스산업협회를 거쳐 시설대여회사들에 알려진 것(s37)까지 살피고, 등록대상이 아닌 차량에 관한 관행이 성립했는지(s40)를 판단 하나로 부정했다. 견해표명만으로 옮기면 다툼이 된 적용 범위와 전파를 비켜 간다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "리스산업협회에서도 위 지시문서를 입수하여 원고 등 소속 시설대여회사에 이를 알린 사실" -/
  f1 : w.practiceGrounds = [.statement, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "비과세 관행이 성립되어 있었다고 볼 수 없고" -/
  a1 : ¬ w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement, .other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C96Nu17486
