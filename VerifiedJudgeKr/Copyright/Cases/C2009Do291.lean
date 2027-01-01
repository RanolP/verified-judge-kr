import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2011-02-10 선고 2009도291 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2011-02-10_2009도291.md` (sha256 `ee40a25d30467cc7…`).
문장 대장: `docs/copyright/ledger/2009도291.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Do291

namespace I1

/-!
## 쟁점 2009도291-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s14] 원문: "대비대상으로 삼아서는 안 된다"

이 판결이 스스로 세운 법리로 증명함: facts_not_protected, map_creativity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "여행지의 역사, 관련 교통 및 위치 정보, 운영시간, 전화번호 및 주소, 입장료, 쇼핑, 식당 및 숙박 정보 등에 관한 부분" -/
  f1 : w.contentIsObjectiveFacts
  /-- [s13] 원문: "그 내용이 되는 마인강 등의 자연적 현상과 도로, 건물, 지하철 등의 인문적 현상" -/
  f2 : w.mapShowsRealWorld

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "별다른 특색 없이 일반적인 표현형식에 따라 있는 그대로 기술한 것에 지나지 아니하므로" -/
  a1 : w.restCommonplace
  /-- [s13] 원문: "종래의 통상적인 방식과 특별히 다르게 표현되어 있지는 않고 그 표현된 내용의 취사선택도 일반적인 여행지도와 별반 다를 것이 없으므로" -/
  a2 : w.mapInCommonManner

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PortionExcluded w .information ∧ PortionExcluded w .map := by
  exact ⟨.unprotected (.information hf.f1 ha.a1), .unprotected (.map hf.f2 ha.a2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contentIsObjectiveFacts := True
    mapShowsRealWorld := True
    restCommonplace := True
    mapInCommonManner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도291-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s16] 원문: "실질적 유사성이 있다고 할 수도 없다"

**미증명** (no_facts): 주관적 묘사 부분의 실질적 유사성이 다툼이다. 통상적 표현을 빼면 남는 유사 어휘의 "비중이 미미 … 감지된다고 보기는 어렵다"는 결론 판단뿐이다. 빠진 사실: 남는 어휘의 구체 내용과 그것이 통상적 표현인지.
-/

end I2

namespace I3

/-!
## 쟁점 2009도291-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s18] 원문: "이들 사이에 실질적 유사성이 있다고 할 수 없고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "다수의 여행책자가 취하고 있는 일반적인 구성형태일 뿐" -/
  a1 : w.sharedPartsCommonplace
  /-- [s18] 원문: "구체적으로 선택된 정보, 정보의 분류 및 배열 방식 등에서 큰 차이를 보이고 있어" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .distribution := by
  exact ⟨.notSimilar (.onlyCommonShared ha.a1 ha.a2), .notSimilar (.onlyCommonShared ha.a1 ha.a2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Copyright.Ledger.Cases.C2009Do291
