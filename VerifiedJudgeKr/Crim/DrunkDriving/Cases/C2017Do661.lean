import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2017-09-21 선고 2017도661 (교통사고처리특례법위반·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2017-09-21_2017도661.md` (sha256 `47ab547f6bdb8a8b…`).
문장 대장: `docs/dui44/ledger/2017도661.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2017Do661

namespace I1

/-!
## 쟁점 2017도661-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "피고인에 대한 호흡측정에 의한 혈중알코올농도 측정 결과(0.047%)의 증명력을 부정할 수는 없다"

**미증명** (court_undetermined): 대법원은 호흡측정 결과(0.047%)의 증명력을 부정한 원심 판단이 법리오해라고만 하고 파기환송했다. 운전 당시 혈중알코올농도가 기준치 이상이었는지(위드마크 역추산 0.053%를 받아들일지)는 판단하지 않았다. 0.053%는 경찰공무원이 산출한 값(s16)이고 법원이 운전 당시 농도로 인정한 값이 아니어서 bac로 옮기지 않았다. 0.047%는 운전 48분 뒤의 측정치여서 역시 bac가 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 다음 날인 2015. 6. 7. 05:30경부터 덤프트럭을 운전하다가" -/
  f1 : w.actDate = some 20150607
  /-- [s13] 원문: "덤프트럭을 운전하다가 같은 날 06:38경 이 사건 교통사고를 일으켰다" -/
  f2 : w.operation = some .drove

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Driving w ∧ Std05 w ∧ OffRoadIncluded w := by
  refine ⟨Or.inl hf.f2, ?_, ?_⟩
  · simp [Std05, byVersion, hf.f1]
  · simp [OffRoadIncluded, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20150607
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2017Do661
