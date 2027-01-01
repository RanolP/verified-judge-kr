import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2005-01-27 선고 2002도965 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2005-01-27_2002도965.md` (sha256 `5c058f67b3b23fe7…`).
문장 대장: `docs/copyright/ledger/2002도965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2002Do965

namespace I1

/-!
## 쟁점 2002도965-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s56] 원문: "그 도면 중 일부는 그 저작자를 공소외 1 회사로 볼 수 없고"

**미증명** (no_facts): KJVTS-001·003·029·031·032·038은 아래 부분 증명이 된다. 같은 쟁점의 KJVTS-002·023~028(실장도)은 [s41]이 "동일성이 있다고 할 수 없을 정도로 차이가 많으므로 … 공소외 3이 작성한 것으로 봄이 상당"하다고 저작자를 바로 판단할 뿐이고, 누가 모양을 정했는지의 원자 사실이 없다. 그 판단을 받으면 결론을 전제로 받는 것이 된다. 빠진 사실: 실장도의 구체적 모양을 실제로 누가 정했는지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "공소외 3은 공소외 1 회사의 직원이 아니어서" -/
  f1 : w.makerNotEmployee
  /-- [s41] 원문: "위 도면들을 이처럼 입찰시방서 도면과 다른 모양으로 구체화한 것은 공소외 3인데" -/
  f2 : w.makerGaveConcreteForm

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoRight w := by
  exact .outsiderMade hf.f1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    makerNotEmployee := True
    makerGaveConcreteForm := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002도965-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s43] 원문: "이를 단순 복제한 KJVTS-033 도면의 창작성도 인정할 수 없다"

이 판결이 스스로 세운 법리로 증명함: prior_and_common, prior_copy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "시방서 그림 4-12, 4-13(수사기록 916, 917쪽)과 실제로 동일한 그림" -/
  f1 : w.identicalToPrior
  /-- [s43] 원문: "인천지하철 승인도면의 도면번호 ICVTS-035 도면과 동일한 도면" -/
  f2 : w.partsInEarlierWorks

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s43] 원문: "단순한 직육면체 모양의 랙(Rack)이라는 장치를 통상적인 방법으로 간략하게 도시한 것" -/
  a1 : w.restCommonplace

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PortionNotInfringed w .sameAsSpecification .reproduction ∧ PortionNotInfringed w .sameAsEarlierDrawing .reproduction := by
  exact ⟨.noWork (.sameAsSpecification hf.f1), .noWork (.sameAsEarlierDrawing hf.f2 ha.a1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    identicalToPrior := True
    partsInEarlierWorks := True
    restCommonplace := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2002도965-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s56] 원문: "작성자의 창조적 개성이 드러나 있다고 보기 어려워 그 저작물성을 인정할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: prior_and_common
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "광주지하철 입찰시방서 도면에 표시된 순서 및 위치를 그대로 따른 것" -/
  f1 : w.partsInEarlierWorks
  /-- [s47] 원문: "CAD프로그램에서 제공하고 있는 정형화된 실물그림 중 하나를 선택한 것" -/
  f2 : w.stockShapesFromSoftware

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s56] 원문: "일반적인 도면 작성방법에 따라 작성된 것으로서" -/
  a1 : w.restCommonplace

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotInfringes w .reproduction := by
  exact .noWork (.priorAndCommonplace hf.f1 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True
    stockShapesFromSoftware := True
    restCommonplace := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Copyright.Ledger.Cases.C2002Do965
