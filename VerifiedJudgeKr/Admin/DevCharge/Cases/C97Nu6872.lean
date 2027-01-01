import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-12-28 선고 97누6872 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-28_97누6872.md` (sha256 `11f87d294d4f4311…`).
문장 대장: `docs/devcharge5/ledger/97누6872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu6872

namespace I1

/-!
## 쟁점 97누6872-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s13] 원문: "건축물의 건축과 그에 수반되는 지목변경을 요소로 하는 법 제5조 제1항 제10호 소정의 개발사업에 해당하는 것이어서"

**미증명** (no_facts): 사업의 인가(건축허가)일과 토지 전체의 면적·지역을 판결문이 적지 않았다. 지목변경 사업은 1993. 8. 12. 신설돼 KindMet에도 인가일이 필요하다. 인가일이 그 이후라면 종류 요건을 갖춘다는 조건부 결론만 부분 증명했다. 지목변경만으로 개발이익 유무를 따져 일부 토지를 빼서는 안 된다는 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "건축물의 건축과 그에 수반되는 지목변경을 요소로 하는" -/
  f1 : w.kind = some .landCategory
  /-- [s12] 원문: "주유소시설이 신축됨으로써" -/
  f2 : w.built = some true
  /-- [s12] 원문: "주유소시설이 신축됨으로써 그 지목이 잡종지로 변경되었으나" -/
  f3 : w.categoryChanged = some true
  /-- [s12] 원문: "주유소시설이 신축됨으로써" -/
  f4 : w.buildingUse = some .gasStation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∀ d, w.permitDate = some d → 19930812 ≤ d) → KindMet w := by
  intro h
  simp only [KindMet, hf.f1]
  exact ⟨hf.f2, Or.inr (Or.inr (Or.inl hf.f4)), hf.f3, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    built := some true
    categoryChanged := some true
    buildingUse := some .gasStation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu6872
