import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2019-02-28 선고 2016다271608 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-02-28_2016다271608.md` (sha256 `3fd0d496d5fd75f7…`).
문장 대장: `docs/copyright/ledger/2016다271608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Da271608

namespace I1

/-!
## 쟁점 2016다271608-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s10] 원문: "저작권 침해에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 게시·무허락은 부분 증명된다. 동영상의 저작물성은 "누군가의 노력으로 제작된 것임을 알 수 있"다는 이유뿐이고 창작적 표현에 관한 사실이 없다. 빠진 사실: 동영상의 촬영·편집 내용.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 허락 없이 이 사건 동영상을 피고 사이트에 개설된 카페에 업로드하여" -/
  f1 : w.postedOnline
  /-- [s9] 원문: "원고의 허락 없이 이 사건 동영상을 피고 사이트에 개설된 카페에 업로드하여" -/
  f2 : ¬ w.holderLicense

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .interactiveTransmission ∧ Unpermitted w .interactiveTransmission := by
  exact ⟨.posted hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnline := True
    holderLicense := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다271608-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s31] 원문: "조치를 할 의무를 부담한다고 보기 어렵다"

이 판결이 스스로 세운 법리로 증명함: osp_specific_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 사이트의 회원들은 원고의 허락 없이 이 사건 동영상을 피고 사이트에 개설된 카페에 업로드하여" -/
  f1 : w.onlyHostedMemberPosts
  /-- [s15] 원문: "게시물의 제목 등을 구체적·개별적으로 특정하지는 않았다" -/
  f2 : w.takedownRequestUnspecific

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "기술적·경제적으로 관리·통제할 수 있었다고 보기도 어렵다" -/
  a1 : ¬ w.manageControlFeasible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.takedownDutyAnyway ≠ some true → NoOmissionAiding w := by
  exact fun h => .noDuty hf.f1 (.unspecifiedAndUncontrollable hf.f2 ha.a1 h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyHostedMemberPosts := True
    takedownRequestUnspecific := True
    manageControlFeasible := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2016Da271608
