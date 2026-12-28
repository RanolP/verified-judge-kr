import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-10-09 선고 91다14406 (부당정직무효확인등)

원문: precedent-kr `민사/대법원/대법원_1992-10-09_91다14406.md` (sha256 `f25bf63ee5a12b0a…`).
문장 대장: `docs/overt56/ledger/91다14406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C91Da14406

namespace I1

/-!
## 쟁점 91다14406-1 — hold-out(사후 검증)

법원의 결론: 1주의 근로시간이 기준근로시간을 넘지 않았다
[s10] 원문: "그와 같은 근무명령은 근로기준법 소정의 주당 46시간 근무제에 관한 규정을 위배한 것으로 보기는 어렵다고 할 것이다"

**미증명** (other): 순환: 다툰 점은 일요일 아닌 유급휴일의 시간이 1주의 근로시간에 드는지다. 그 주의 실근로시간이 40시간(2400분)이라는 값은 유급휴일 하루를 뺀 5일로 계산해야만 나오므로 그 다툼에 대한 대법원의 답(s10)을 전제로 받는 것이 된다. 취업규칙과 근무명령을 적은 s9에는 40시간이 나오지 않는다. 그래서 그 값을 뺐다. 그 주의 기준근로시간이 46시간(2760분)이라는 점만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "토요일인 같은 해 10.7.에 6시간만 근무하고 퇴근하기로 결의하고" -/
  f2 : w.workFirst = some 19891007
  /-- [s15] 원문: "토요일인 같은 해 10.7.에 6시간만 근무하고 퇴근하기로 결의하고" -/
  f3 : w.workLast = some 19891007

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdOver w 19891007 19891007 2760 := by
  exact ⟨hf.f2, hf.f3, by decide, .h46 (by decide) (by decide), .h46 (by decide) (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 19891007
    workLast := some 19891007 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C91Da14406
