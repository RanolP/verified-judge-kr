import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1993-06-11 선고 92누14021 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-06-11_92누14021.md` (sha256 `f878c9a55560f27d…`).
문장 대장: `docs/stateprop72/ledger/92누14021.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C92Nu14021

namespace I1

/-!
## 쟁점 92누14021-1 — 검증용(사후 검증)

법원의 결론: 그 토지를 점용료의 기준 토지로 삼을 수 있다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 충분히 수긍이 가고"

**미증명** (vocab_gap): 순환: 기준 토지를 건물 외곽의 상가지역 토지로 바꾼 것이 옳은지가 바로 다툰 점이고, 그 답은 기준 토지의 용도가 점용의 주된 사용 목적과 같거나 비슷한지(refSimilarUse)에 달려 있다. 이를 판단 전제로 받지 않았다. 도로 위아래에 상가·아파트 복합건물을 소유한다는 점용 모습과 상가지역 대지라는 용도를 견주어 비슷하다고 끌어내는 어휘·규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도로법 제80조의2" -/
  f1 : w.regime = .road
  /-- [s10] 원문: "서울특별시 도로점용료징수조례상 점용료 산정의 기준이 되는 인근토지" -/
  f2 : w.refRule = some .nearby
  /-- [s10] 원문: "이용현황이 대지인 위 건물 외곽의 상가지역 토지를 적용한" -/
  f3 : w.refIsRoad = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.refSimilarUse → RefProper w := by
  intro h
  simp only [RefProper, hf.f2]
  exact ⟨hf.f3, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    refRule := some .nearby
    refIsRoad := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C92Nu14021
