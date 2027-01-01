import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2013-12-26 선고 2011두1245 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두1245.md` (sha256 `0404842535b8494c…`).
문장 대장: `docs/cit40/ledger/2011두1245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2011Du1245

namespace I2

/-!
## 쟁점 2011두1245-2 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s20] 원문: "원심의 판단에 상고이유의 주장과 같이 매매대금의 익금 귀속"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "용도변경이 성사될 경우에는 당초 약정한 1,460억 6,500만 원을 기준으로 매매대금 액수를 사후정산하여 확정하기" -/
  f1 : w.item = .asset
  /-- [s18] 원문: "2004. 12. 28. 이 사건 부지에 대한 용도변경이 사실상 불가능한 상황으로 일단락된 이상" -/
  f2 : w.conditionMet = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "용도변경이 성사될 경우에 지급받을 수 있는 나머지 매매대금" -/
  a1 : w.contingent = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Outside w := by
  exact Or.inr (.conditionPending (.inl hf.f1) ha.a1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .asset
    conditionMet := some false
    contingent := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2011두1245-4 — 보정용

법원의 결론: 결론을 내지 않았다
[s35] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 감액에 사업상 정당한 사유가 있었는지 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "2005. 3. 22.경" -/
  f1 : w.cancelled = some 20050322
  /-- [s34] 원문: "감액분 70억 원을 익금에 산입한 부분" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cancelled := some 20050322
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Timing.Cases.C2011Du1245
