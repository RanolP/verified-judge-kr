import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2008-02-01 선고 2007두24920 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-02-01_2007두24920.md` (sha256 `fecf2dcdc36b45de…`).
문장 대장: `docs/devcharge5/ledger/2007두24920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2007Du24920

namespace I1

/-!
## 쟁점 2007두24920-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다
[s14] 원문: "그 면적은 660㎡에 미달하는 331㎡에 지나지 아니하므로 위 법령에 따른 개발부담금 부과대상에 해당하지 아니한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "지목변경이 이루어진 것은 이 사건 토지뿐" -/
  f1 : w.kind = some .landCategory
  /-- [s14] 원문: "원고가 2002. 12. 23. 피고로부터" -/
  f2 : w.permitDate = some 20021223
  /-- [s14] 원문: "도시계획구역 중 일반주거지역인 서울 마포구 상수동 156-2" -/
  f3 : w.zone = some .metroUrban
  /-- [s14] 원문: "지목변경이 이루어진 것은 이 사건 토지뿐이라고 할 것이고, 그 면적은 660㎡에 미달하는 331㎡" -/
  f4 : w.changedArea = some 33100
  /-- [s14] 원문: "서울 마포구 상수동 156-2" -/
  f5 : w.capitalRegion = some true

theorem holding (w : World) (hf : Findings w) : BelowAlone w := by
  exact ⟨66000, 33100, ⟨20021223, hf.f2, Or.inr ⟨.metroUrban, hf.f3, by simp [threshold, ordinaryThreshold]⟩⟩, by simp [baseArea, hf.f1, hf.f4], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 20021223
    zone := some .metroUrban
    changedArea := some 33100
    capitalRegion := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2007Du24920
