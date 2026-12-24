import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-07-14 선고 2008두17479 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2008두17479.md` (sha256 `fad69a92255bcd88…`).
문장 대장: `docs/cit41/ledger/2008두17479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du17479

namespace I2

/-!
## 쟁점 2008두17479-2 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s16] 원문: "그와 같이 한 원심의 결론은 결국 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "조합원들로부터 대지와 주택 등을 출자받아" -/
  f1 : w.method = .contributedAsset
  /-- [m1] 원문: "구 법인세법 시행령(2007. 2. 28. 대통령령 제19891호로 개정되기 전의 것) 제11조 제2호, 제72조 제1항 제3호" -/
  f2 : w.citedEra = some .r1999
  /-- [m1] 원문: "구 법인세법 시행령" -/
  f3 : w.acqDate = none

theorem holding (w : World) (hf : Findings w) : basis w = some .bookedContribution := by
  simp [basis, era, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .contributedAsset
    citedEra := some .r1999
    acqDate := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2008Du17479
