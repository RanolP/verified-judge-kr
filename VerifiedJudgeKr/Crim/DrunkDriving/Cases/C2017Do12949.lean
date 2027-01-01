import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2018-12-13 선고 2017도12949 (도로교통법위반(음주측정거부)·범인도피)

원문: precedent-kr `형사/대법원/대법원_2018-12-13_2017도12949.md` (sha256 `cc6ed0a318a1093d…`).
문장 대장: `docs/dui44/ledger/2017도12949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2017Do12949

namespace I1

/-!
## 쟁점 2017도12949-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s41] 원문: "아니면 경찰관의 조치가 여전히 불법체포에 해당하여 피고인 1이 불법체포 상황에서 음주측정요구에 불응한 것은 음주측정거부에 해당하지 않는 것인지 다시 판단할 필요가 있다"

**미증명** (court_undetermined): 대법원은 원심의 무죄 판단(위법한 체포 중의 측정 요구)을 파기하면서도, 현장 이탈 시도로 이미 음주측정거부죄가 성립한 것인지 아니면 여전히 불법체포 상태의 측정 요구여서 성립하지 않는 것인지는 원심이 다시 판단하라고 했다(s41). 죄의 성립 여부와 체포의 적법성(custodyLawful)을 법원이 정하지 않았다. 경찰관이 피고인을 5분쯤 가지 못하게 제지한 사실(s33, s34)이 '체포'인지도 법원이 정하지 않아 inCustody로 옮기지 않았다. 차종도 인정사실에 없다(주차된 승용차는 경찰관이 확인한 정황으로만 적혀 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "피고인 1은 2016. 5. 2. 새벽 술을 마신 상태로 운전하다가" -/
  f1 : w.actDate = some 20160502
  /-- [m1] 원문: "구 도로교통법(2018. 3. 27. 법률 제15530호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 15530
  /-- [s25] 원문: "술을 마신 상태로 운전하다가" -/
  f3 : w.operation = some .drove
  /-- [s35] 원문: "음주측정기가 도착한 후 공소외 1은 피고인 1에게 약 10분 간격으로 4회 음주측정을 요구하였는데" -/
  f4 : w.request = some .breathalyzer
  /-- [s35] 원문: "이에 불응하는 피고인 1" -/
  f5 : w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "피고인 1은 술에 취한 상태에서 자동차를 운전하였다고 인정할 만한 상당한 이유가 있었다고 보이는 상황이었으므로" -/
  a1 : Suspicion w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalSubject w ∧ RequestGround w ∧ NotComplied w := by
  refine ⟨Or.inr ⟨?_, ha.a1⟩, Or.inr ⟨?_, ha.a1⟩, Or.inl ⟨hf.f4, Or.inl hf.f5⟩⟩
  · simp [SuspicionEra, byVersion, hf.f1]
  · simp [SuspicionGround, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20160502
    lawBefore := some 15530
    operation := some .drove
    request := some .breathalyzer
    response := some .refused
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Suspicion, SensorOnly, OpenPlace, ClosedPremises, UnableToBlow, LungShort]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2017Do12949
