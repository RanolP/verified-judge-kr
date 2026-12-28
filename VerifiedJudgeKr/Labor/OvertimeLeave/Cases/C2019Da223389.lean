import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2024-04-12 선고 2019다223389 (임금)

원문: precedent-kr `민사/대법원/대법원_2024-04-12_2019다223389.md` (sha256 `fedfb199c2ae9b2e…`).
문장 대장: `docs/overt56/ledger/2019다223389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2019Da223389

namespace I1

/-!
## 쟁점 2019다223389-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "책임자수당의 지급 대상자라는 점만으로는 원고 1 등 전부가 기업경영자와 일체를 이루는 입장에 있고 자기의 근무시간에 대한 자유재량권을 가지는 지위에 있다고 단정하기 어렵다."

**미증명** (court_undetermined): 대법원은 원고별 담당 업무와 감독 정도를 심리하지 않은 채 단정하기 어렵다며 심리미진으로 파기환송했을 뿐, 원고들이 관리·감독 업무 종사자인지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고는 본점과 분점을 합하여 직원이 12명에 불과한데" -/
  f1 : w.headcount = some 12

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  intro n h
  rw [hf.f1] at h
  cases h
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    headcount := some 12 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2019Da223389
