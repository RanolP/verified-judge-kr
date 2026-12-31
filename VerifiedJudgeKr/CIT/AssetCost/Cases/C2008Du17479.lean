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

**미증명** (rule_gap): 다툼은 재건축조합에 일반 분양 소득이 생겨 귀속·분배되는가다. 원가 측정치는 다투지 않아 증명해도 다툼을 가르지 못한다. 판결문은 장부가액이 시가를 넘는지(영 제72조 제1항 제3호 단서)도 적지 않았다. 2007두19799 s12는 그 사건의 사실에 대한 적용 문장이고 이 판결 s16도 그것을 참조한 적용 문장이라, 일반 분양 소득이 조합에 귀속한다는 규칙을 만들면 다툰 결론을 규칙으로 옮기는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "조합원들로부터 대지와 주택 등을 출자받아" -/
  f1 : w.method = .contributedAsset
  /-- [m1] 원문: "구 법인세법 시행령(2007. 2. 28. 대통령령 제19891호로 개정되기 전의 것) 제11조 제2호, 제72조 제1항 제3호" -/
  f2 : w.era = some .r1999

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .contributedAsset
    era := some .r1999 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2008Du17479
