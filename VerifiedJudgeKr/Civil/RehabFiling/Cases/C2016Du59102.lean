import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2018-06-12 선고 2016두59102 (과징금납부명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-06-12_2016두59102.md` (sha256 `f83909720d1024da…`).
문장 대장: `docs/rehab152/ledger/2016두59102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Du59102

namespace I1

/-!
## 쟁점 2016두59102-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s14] 원문: "이 사건 공동행위 중 원고에 대한 회생절차개시결정 전까지 부분에 대한 피고의 과징금 청구권은 채무자회생법 제118조 제1호에 따른 회생채권임에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 공동행위 중 원고에 대한 회생절차개시결정 전까지 부분에 대한 피고의 과징금 청구권" -/
  f1 : w.cause = some .violation
  /-- [s14] 원문: "원고에 대한 회생절차개시결정 전까지 부분" -/
  f2 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.causeOn = none

theorem holding (w : World) (hf : Findings w) : Rehab118 w := by
  simp [Rehab118, CauseBefore, hf.f1, hf.f2, hf.f9]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .violation
    causeBefore := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Du59102
