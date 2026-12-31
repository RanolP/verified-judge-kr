import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2003-11-14 선고 2003도2735 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2003-11-14_2003도2735.md` (sha256 `f0e82e67af919892…`).
문장 대장: `docs/jeop326/ledger/2003도2735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2003Do2735

namespace I1

/-!
## 쟁점 2003도2735-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s17] 원문: "추후 제출된 공소장에 의한 적법한 공소제기에 기하여 실체심리를 진행하였으므로 이에 기하여 유·무죄의 실체판단을 하였어야 할 것임에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: late_filing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "검사는 2003. 1. 21. 피고인에 대하여 벌금 50,000원의 형을 구하는 약식명령을 청구하는 공소장을 제출하였고" -/
  f1 : w.indictmentFiled = some true
  /-- [s8] 원문: "검사는 2002. 11. 16. 이 사건에 관하여 피고인으로부터 정식재판청구가 있다고 오인하여 그대로 사건기록을 제1심법원에 송부한 사실" -/
  f2 : w.recordsOnlyOn = some 20021116
  /-- [s15] 원문: "검사는 2003. 1. 21. 피고인에 대하여 벌금 50,000원의 형을 구하는 약식명령을 청구하는 공소장을 제출하였고" -/
  f3 : w.indictmentOn = some 20030121

theorem holding (w : World) (hf : Findings w) : LateFiling w := by
  exact ⟨hf.f1, 20021116, 20030121, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    indictmentFiled := some true
    recordsOnlyOn := some 20021116
    indictmentOn := some 20030121 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2003Do2735
