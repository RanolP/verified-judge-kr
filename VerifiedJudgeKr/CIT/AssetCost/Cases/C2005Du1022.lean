import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2005-11-10 선고 2005두1022 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-11-10_2005두1022.md` (sha256 `070c9d504979c7ae…`).
문장 대장: `docs/cit41/ledger/2005두1022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2005Du1022

namespace I1

/-!
## 쟁점 2005두1022-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s10] 원문: "가산한 가액으로 산정하여야 한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 합병신주의 취득" -/
  f1 : w.method = .mergerShare
  /-- [m1] 원문: "법인세법 시행령 제72조 제1항 제4호" -/
  f2 : w.citedEra = some .r1999
  /-- [m1] 원문: "법인세법 시행령 제72조" -/
  f3 : w.acqDate = none

theorem holding (w : World) (hf : Findings w) : basis w = some .priorBookPlusDividend := by
  simp [basis, era, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .mergerShare
    citedEra := some .r1999
    acqDate := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2005Du1022
