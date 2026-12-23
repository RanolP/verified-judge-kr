import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1984-09-25 선고 84누263 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-25_84누263.md` (sha256 `32f4df725caf7dcf…`).
문장 대장: `docs/lux13/ledger/84누263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C84Nu263

namespace I1

/-!
## 쟁점 84누263-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s11] 원문: "위 공부상의 대지면적 전체가 위 건물에 부속된 대지라 할 것이니 이런 취지에서 한 원심판시는 정당하고"

이 판결이 스스로 세운 법리로 증명함: site_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산은 주거용 건물로서" -/
  f1 : w.dwelling = true
  /-- [s9] 원문: "원고는 1982.6.10. 서울 영등포구 (주소 1 생략) 대 1041평방미터(315평-1983.1.7. 그중 일부가 (주소 2 생략) 대 400평방미터로 토지대장상 분할됨)및 그 지상 연와조평옥개 2층 건물주택 1동 건평 55평 7홉 5작 외 2층 39평 2홉 4작 지하실 57평 3홉 3작에 관하여 소유권이전등기를 경료하여 취득하였는바" -/
  f2 : w.date = some 19820610
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeBefore = none
  /-- [s9] 원문: "지적도상의 면적은 1041평방미터이나" -/
  f4 : Area.m2 10410000 ∈ w.landParts
  /-- [s9] 원문: "건물에 대한 과세시가표준액은 위 지하실부분을 제외하더라도 금 18,998,000원이 된다" -/
  f5 : ∃ v, w.bldgValue = some v ∧ 18998000 ≤ v

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 공부상의 대지면적 전체가 위 건물에 부속된 대지라 할 것이니" -/
  a1 : w.landCounts (.m2 10410000)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : HouseAreaMet w := by
  refine ⟨hf.f1, std80, .v80 ?_, Or.inr (Or.inl ?_)⟩
  · simp [DecreeV, inForce, hf.f3, hf.f2]
  · refine Or.inr ⟨[.m2 10410000], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    subst hm
    exact ⟨hf.f4, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19820610
    dwelling := true
    landParts := [.m2 10410000]
    bldgValue := some 18998000
    landCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C84Nu263
