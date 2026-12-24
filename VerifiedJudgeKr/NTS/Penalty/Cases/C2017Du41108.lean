import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2022-01-14 선고 2017두41108 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-14_2017두41108.md` (sha256 `37decc0bba124158…`).
문장 대장: `docs/nts48/ledger/2017두41108.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2017Du41108

namespace I3

/-!
## 쟁점 2017두41108-3 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s34] 원문: "신고불성실가산세와 2013. 2. 7. 이후에 발생한 납부불성실가산세도 부과할 수 없다"

**미증명** (no_facts): 다툼: 횡령 사실을 안 뒤의 가산세도 부과할 수 없는가(정당한 사유 판단의 기준시점). 빠진 것: 법리(s28)의 "특별한 사정이 없는 한"에 관해 이 사건에 특별한 사정이 없다고 말한 문장. 없음을 전제로 두지 않았다. 기한 당시의 면제 사유까지만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2013. 2. 6.경 비로소 종업원들의 횡령 사실을 알게 되었다는 것이고, 누락된 원고들의 매출에 관한 종합소득세, 부가가치세, 개별소비세 및 교육세의 신고·납부기한은 모두 그 이전" -/
  f1 : ∃ d, w.deadline = some d ∧ d < 20130206
  /-- [s33] 원문: "누락된 원고들의 매출" -/
  f2 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "2013. 2. 6. 이전에 원고들이 위조 입장권 판매대금을 매출로 신고하지 않은 데에 정당한 사유가 있다는 원심판단은 정당" -/
  a1 : ∀ d, d < 20130206 → JustCause w d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d, w.deadline = some d ∧ Excused w d := by
  obtain ⟨d, hd, hlt⟩ := hf.f1
  exact ⟨d, hd, Or.inl (ha.a1 d hlt)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    deadline := some 20100101
    performanceUnexpectable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨20100101, rfl, by decide⟩, rfl⟩, ⟨fun _ _ => Or.inr trivial⟩⟩

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2017두41108-4 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s34] 원문: "신고불성실가산세와 2013. 2. 7. 이후에 발생한 납부불성실가산세도 부과할 수 없다"

**미증명** (no_facts): 다툼: 횡령 사실을 안 뒤의 가산세도 부과할 수 없는가(정당한 사유 판단의 기준시점). 빠진 것: 법리(s28)의 "특별한 사정이 없는 한"에 관해 이 사건에 특별한 사정이 없다고 말한 문장. 없음을 전제로 두지 않았다. 기한 당시의 면제 사유까지만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2013. 2. 6.경 비로소 종업원들의 횡령 사실을 알게 되었다는 것이고, 누락된 원고들의 매출에 관한 종합소득세, 부가가치세, 개별소비세 및 교육세의 신고·납부기한은 모두 그 이전" -/
  f1 : ∃ d, w.deadline = some d ∧ d < 20130206
  /-- [s33] 원문: "누락된 원고들의 매출" -/
  f2 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "2013. 2. 6. 이전에 원고들이 위조 입장권 판매대금을 매출로 신고하지 않은 데에 정당한 사유가 있다는 원심판단은 정당" -/
  a1 : ∀ d, d < 20130206 → JustCause w d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d, w.deadline = some d ∧ Excused w d := by
  obtain ⟨d, hd, hlt⟩ := hf.f1
  exact ⟨d, hd, Or.inl (ha.a1 d hlt)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    deadline := some 20100101
    performanceUnexpectable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨20100101, rfl, by decide⟩, rfl⟩, ⟨fun _ _ => Or.inr trivial⟩⟩

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Penalty.Cases.C2017Du41108
