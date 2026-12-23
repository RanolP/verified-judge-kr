import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2009-05-14 선고 2008두14067 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2008두14067.md` (sha256 `fcc04a9eceab3b3a…`).
문장 대장: `docs/metro13/ledger/2008두14067.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2008Du14067

namespace I1

/-!
## 쟁점 2008두14067-1 — 보정용

법원의 결론: 중과하지 않는다
[s32] 원문: "설립등기를 마친 후 폐업을 하여 사업실적이 없는 상태에 있는 법인의 주식 전부를 제3자가 매수한 다음 법인의 임원, 자본, 상호, 목적사업 등을 변경한 경우가 법인의 설립에 해당한다고 볼 수는 없으며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 7843
  /-- [m2] 원문: "구 지방세법 시행령(2008. 2. 29. 대통령령 제20708호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 20708
  /-- [s34] 원문: "법 제138조 제1항 제3호 소정의 법인의 설립의 해석·적용에 관한 법리를 오해하여" -/
  f3 : w.basis = .metroCorp
  /-- [s33] 원문: "부동산등기를 등록세 등 중과대상으로 판단한 원심판결에는" -/
  f4 : w.tax = .registration
  /-- [s15] 원문: "소외인이 이를 인수하면서 신규로 사업자등록을 하고" -/
  f5 : w.eventKind = .takeover

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f3
  simp only [TriggerMet, hf.f5]
  intro ⟨hd, _⟩
  rcases hd with ⟨_, ht⟩ | ⟨hl, _⟩
  · rw [hf.f4] at ht
    cases ht
  · simp [lawHas, hf.f1] at hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    decreeBefore := some 20708
    eventKind := .takeover }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2008Du14067
