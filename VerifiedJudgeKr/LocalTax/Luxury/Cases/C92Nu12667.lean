import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1993-05-25 선고 92누12667 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누12667.md` (sha256 `7cdabe020e90b000…`).
문장 대장: `docs/lux13/ledger/92누12667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C92Nu12667

namespace I1

/-!
## 쟁점 92누12667-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "1구의 건물의 대지면적이 662㎡를 초과하는 경우에 인정되는 고급주택과 그 대지를 각 구분하여 취득한 것으로서 중과세의 요건이 충족되었다고 보아야 할 것이다"

**미증명** (no_facts): 취득일이 판결문에 없고 '개정되기 전의 것' 표기도 없어 적용할 시행령 버전(HouseVer)을 고를 수 없다(s8의 662㎡·1,500만 원은 법령 문장이라 사실의 출처로 쓰지 않는다). 처분의 근거(ground)를 직접 말하는 문장도 없다. 제11571호 기준(std85)이 적용된다면 대지면적형 요건(대지 600㎡ + 468㎡ > 662㎡, 과세시가표준액 1,500만 원 초과)이 충족된다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "면적 288.56㎡의 이 사건 2층 주택이 서 있고" -/
  f1 : w.dwelling = true
  /-- [s10] 원문: "서울 성북구 (주소 1 생략) 대 600㎡ 지상에는" -/
  f2 : Area.m2 6000000 ∈ w.landParts
  /-- [s10] 원문: "이에 연접한 (주소 2 생략) 대 468㎡는 잔디밭으로 되어 있고" -/
  f3 : Area.m2 4680000 ∈ w.landParts
  /-- [s10] 원문: "위 주택의 과세시가표준액이 1,500만 원을 초과하는 사실은 당사자들이 다투지 아니한다" -/
  f4 : ∃ v, w.bldgValue = some v ∧ 15000000 < v
  /-- [s15] 원문: "원심은 이 사건 주택과 대지는 취득세 중과세 대상이 되는 고급주택이 아니라고 인정한 다음" -/
  f5 : w.tax = .acquisition
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 양필지의 토지 및 그 지상건물은 사실상 1구의 주택과 그 대지를 이루고 있었다는 것이고" -/
  a1 : w.landCounts (.m2 6000000)
  /-- [s10] 원문: "위 (주소 2 생략) 토지는 위 (주소 1 생략) 지상주택의 정원으로 제공되어 위 양필지의 토지 및 그 지상건물은 사실상 1구의 주택과 그 대지를 이루고 있었다는 것이고" -/
  a2 : w.landCounts (.m2 4680000)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.tax = .acquisition ∧ w.dwelling = true ∧ HouseByLand w std85 := by
  refine ⟨hf.f5, hf.f1, ?_, ?_, ?_⟩
  · refine Or.inr ⟨[.m2 6000000, .m2 4680000], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl
    · exact ⟨hf.f2, Or.inl ha.a1⟩
    · exact ⟨hf.f3, Or.inl ha.a2⟩
  · simpa [ValueOver, std85, std80, std75] using hf.f4
  · simp [ValueOver, std85, std80, std75]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dwelling := true
    landParts := [.m2 6000000, .m2 4680000]
    bldgValue := some 15000001
    landCounts := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C92Nu12667
