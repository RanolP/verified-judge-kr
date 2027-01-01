import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1994-02-08 선고 93누7013 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-02-08_93누7013.md` (sha256 `beb0c31558fd2cb0…`).
문장 대장: `docs/lux13/ledger/93누7013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C93Nu7013

namespace I1

/-!
## 쟁점 93누7013-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "에 해당하여 취득세 중과대상이 됨에도 불구하고 이와 달리 본 원심은 지방세법상 고급주택의 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: site_area, split_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1990.12.7. 자녀인 원고들에게 각 1/5 지분씩 증여한데 대하여" -/
  f1 : w.date = some 19901207
  /-- [s7] 원문: "그 지분을 취득한 원고들에게 이 사건 취득세 중과세처분을 하였으나" -/
  f2 : w.tax = .acquisition
  /-- [s7] 원문: "피고가 분필토지를 지방세법시행령 제84조의 3 제1항 제2호 (2)목에 규정된 고급주택의 부속토지로 보아" -/
  f3 : w.ground = .house
  /-- [s7] 원문: "그 지상 주택 314.88㎡를 소유하다가" -/
  f4 : w.dwelling = true
  /-- [s7] 원문: "주택을 둘러싼 대 661㎡만을 주택부지(종전토지)로 남겨두고" -/
  f5 : Area.m2 6610000 ∈ w.landParts
  /-- [s7] 원문: "나머지 대 1,102㎡를 (주소 2 생략) 대지(분필토지)로 분할하여" -/
  f6 : Area.m2 11020000 ∈ w.landParts
  /-- [s10] 원문: "위 주택의 과세시가표준액이 1,500만원을 초과하므로" -/
  f7 : ∃ v, w.bldgValue = some v ∧ 15000000 < v
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [s7] 원문: "주택을 둘러싼 대 661㎡만을 주택부지(종전토지)로 남겨두고" -/
  f9 : (Area.m2 6610000, LandUse.homeSite) ∈ w.landUses
  /-- [s10] 원문: "분필토지는 위 주택의 정원을 이루던 부분으로서, 분할 후에도 종전 토지와 한 필지의 외관을 가지고 위 소외 1의 관리하에 사실상 종전 토지의 일부로 사용되고" -/
  f10 : (Area.m2 11020000, LandUse.garden) ∈ w.landUses

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  simp only [Heavy, hf.f3, LuxuryHouse]
  refine ⟨hf.f2, hf.f4, std85, .v85 ?_, Or.inr (Or.inl ⟨?_, ?_, ?_⟩)⟩
  · simp [DecreeV, inForce, hf.f8, hf.f1]
  · refine Or.inr ⟨[.m2 6610000, .m2 11020000], by decide, ?_, by decide⟩
    intro a hm
    simp at hm
    rcases hm with rfl | rfl
    · exact ⟨hf.f5, Or.inr (Or.inl hf.f9)⟩
    · exact ⟨hf.f6, Or.inr (Or.inr (Or.inl hf.f10))⟩
  · simpa [ValueOver, std85, std80, std75] using hf.f7
  · simp [ValueOver, std85, std80, std75]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19901207
    ground := .house
    dwelling := true
    landParts := [.m2 6610000, .m2 11020000]
    bldgValue := some 15000001
    landUses := [(.m2 6610000, .homeSite), (.m2 11020000, .garden)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C93Nu7013
