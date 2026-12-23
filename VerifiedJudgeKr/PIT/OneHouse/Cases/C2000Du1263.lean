import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2001-07-13 선고 2000두1263 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-13_2000두1263.md` (sha256 `31f89395b21f180a…`).
문장 대장: `docs/pit_onehouse/ledger/2000두1263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2000Du1263

namespace I1

/-!
## 쟁점 2000두1263-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "원심은 이 사건 대지의 양도시기를 이 사건 주택의 철거일인 1997. 1. 21.로 보고서 원고가 혼인한 날인 1996. 5. 20.부터 1년 이내에 양도되었으므로 1세대 1주택으로 비과세되어야 한다고 판단하였으니, 원심판결에는 1세대 1주택에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제154조, 제155조 제5항" -/
  f2 : w.decreeBefore = some 16664
  /-- [s10] 원문: "원고가 혼인한 날인 1996. 5. 20." -/
  f3 : w.marriage = some 19960520
  /-- [s7] 원문: "각 1세대 1주택의 요건을 갖추고 있던 원고와 소외인이 1996. 5. 20. 혼인신고를 마친 사실" -/
  f4 : w.others = [{ owner := .spouse, how := .atMarriage }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 대지의 양도일은 대금청산일인 1997. 8. 2.이라 할 것이고" -/
  a1 : w.transfer = some 19970802

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { owner := .spouse, how := .atMarriage }
  · refine ⟨by simp [hf.f4], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt]
    · intro o' ho' _
      simpa [hf.f4] using ho'
  · simp [TempOk, SpecialOk, MarriageOk, MergeOk, On, Off, plusYears, hf.f2, hf.f3, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 16664
    transfer := some 19970802
    marriage := some 19960520
    others := [{ owner := .spouse, how := .atMarriage }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2000Du1263
