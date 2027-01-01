import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2019-11-28 선고 2017두56339 (도로변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-11-28_2017두56339.md` (sha256 `e47c2377c59ae393…`).
문장 대장: `docs/stateprop72/ledger/2017두56339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2017Du56339

namespace I1

/-!
## 쟁점 2017두56339-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s31] 원문: "원고가 개정 도로법 시행 전에 고의·과실이 없이 도로점용허가를 받지 아니하고 도로를 점용한 기간에 대하여 변상금을 징수할 수 없다"

**미증명** (vocab_gap): 순환: 도로법상 통보가 2016. 6. 21.에 처음 있었다는 것은 2012년 사전통지가 도로법상 통보가 아니라는 이 법원의 평가(s28·s29)를 담고 있고, 그것이 결론을 정한다. 그 날짜를 조건으로 남기고, 그때 규칙(부칙 제9조와 제72조 제2항)이 같은 결론을 낸다는 데까지 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "개정 도로법 제72조 제1항에 근거하여 변상금을 부과하겠다는 사전통지를 한 다음" -/
  f1 : w.regime = .road
  /-- [s26] 원문: "‘2011. 7. 1.부터 2011. 9. 3.까지’의 기간에 대하여" -/
  f3 : w.useFrom = some 20110701 ∧ w.useTo = some 20110903

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "고의·과실 없이 도로점용허가를 받지 아니하고 이 사건 무허가점용 부분을 점용한" -/
  a1 : w.noFault

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.roadNotice = some 20160621 → Excluded w := by
  intro hn
  exact Or.inr (Or.inr (Or.inr ⟨hf.f1, ha.a1, Or.inl ⟨20160621, hn, by decide, Or.inl ⟨20110903, hf.f3.2, by decide⟩⟩⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    roadNotice := some 20160621
    useFrom := some 20110701
    useTo := some 20110903
    permit := some .never
    noFault := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2017Du56339
