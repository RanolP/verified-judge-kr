import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2018-11-15 선고 2018도11378 (도로교통법위반(음주운전)·성폭력범죄의처벌등에관한특례법위반(카메라등이용촬영)[음주운전 금지규정을 2회 이상 위반한 사람의 음주운전 행위를 가중 처벌하는 도로교통법 제148조의2 제1항 제1호를 해석함에 있어 유죄판결 등이 확정되지 않은 음주운전 사실도 그 위반 횟수에 포함시킬 수 있는지 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2018-11-15_2018도11378.md` (sha256 `902f0c73bd6e185f…`).
문장 대장: `docs/dui44/ledger/2018도11378.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2018Do11378

namespace I1

/-!
## 쟁점 2018도11378-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s24] 원문: "이 부분 공소사실 기재 음주운전 행위에 대하여는 이 사건 조항을 적용하여야 한다"

이 판결이 스스로 세운 법리로 증명함: prior_unconvicted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "2017. 2. 27. 도로교통법 위반(음주운전) 부분" -/
  f1 : w.actDate = some 20170227
  /-- [s24] 원문: "피고인이 이 부분 공소사실 기재 음주운전 행위 당시 이미 음주운전 금지규정을 2회 위반한 사실이 인정되는 이상" -/
  f2 : w.priorDrunk = some 2

theorem holding (w : World) (hf : Findings w) : RepeatSubject w := by
  refine Or.inl ⟨?_, 2, hf.f2, by decide⟩
  simp [Era2011, byVersion, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20170227
    priorDrunk := some 2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2018Do11378
