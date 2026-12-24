import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-11-25 선고 2003두14802 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-25_2003두14802.md` (sha256 `4dcfbfe71bc6a7cf…`).
문장 대장: `docs/cit40/ledger/2003두14802.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du14802

namespace I1

/-!
## 쟁점 2003두14802-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s16] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 채권 발생(1997. 8. 27.~1998. 3. 31.)은 있으나, 권리 행사에 법률상 제한이 없다는 판단(회사정리절차 중이다)과 약정 지급일이 없다. 처분이 어느 방향이었는지도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997. 4. 1.부터 1998. 3. 31. 까지로 한 원고의 사업연도" -/
  f1 : w.yStart = some 19970401
  /-- [s8] 원문: "1997. 4. 1.부터 1998. 3. 31. 까지로 한 원고의 사업연도" -/
  f2 : w.yEnd = some 19980331
  /-- [s8] 원문: "위 리스계약에 기하여 발생한" -/
  f3 : w.item = .claim
  /-- [s8] 원문: "회사정리개시결정일(1997. 8. 27.)부터 1998. 3. 31.까지의 운용리스료" -/
  f4 : ∃ d, w.claimDate = some d ∧ 19970827 ≤ d ∧ d ≤ 19980331

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 19970401
    yEnd := some 19980331
    item := .claim
    claimDate := some 19980331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2003Du14802
