import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-02-14 선고 2012두17520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-14_2012두17520.md` (sha256 `d78353f4b1f2f105…`).
제1심: 서울행정법원 2011-12-06 선고 2011구단8065, precedent-kr `세무/하급심/서울행정법원_2011-12-06_2011구단8065.md` (sha256 `fdccb58fccbe30e9…`).
문장 대장: `docs/pit104/ledger/2012두17520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2012Du17520

namespace I1

/-!
## 쟁점 2012두17520-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s12] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: grace_not_lost_by_merger
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2011-12-06 선고 2011구단8065 · b17] 원문: "2007년 귀속 양도소득세를 신고·납부하였다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f1 : ∃ t, w.transferDate = some t ∧ 20070101 ≤ t ∧ t < 20080101
  /-- [제1심 서울행정법원 2011-12-06 선고 2011구단8065 · b20] 원문: "세율(20%)을 적용하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.applied = .shareGeneral
  /-- [제1심 서울행정법원 2011-12-06 선고 2011구단8065 · b14] 원문: "중소기업으로 있다가 2004년부터 중소기업 기준을 초과하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f3 : w.smeOutgrownYear = some 2004
  /-- [제1심 서울행정법원 2011-12-06 선고 2011구단8065 · b17] 원문: "2007년 귀속 양도소득세를 신고·납부하였다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f4 : w.shareYear = some 2007
  /-- [s11] 원문: "주식회사 띵소프트를 흡수합병하였다" -/
  f5 : w.graceMerged = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "중소기업인 주식회사 띵소프트" -/
  a1 : w.mergedFirmIsSme

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Applies w := by
  rw [applies_shareGeneral hf.f2]
  obtain ⟨t, ht, _, h2⟩ := hf.f1
  refine not_shareGeneral_of_smeShare w (Or.inr (Or.inr ⟨Or.inr ⟨hf.f5, ha.a1⟩, 2004, 2007, hf.f3, hf.f4, by decide, by decide, by decide, by decide⟩)) ?_
  simp only [Before, ht]
  exact Nat.lt_trans h2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20070102
    applied := .shareGeneral
    smeOutgrownYear := some 2004
    shareYear := some 2007
    graceMerged := some true
    mergedFirmIsSme := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨⟨20070102, rfl, by decide, by decide⟩, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2012Du17520
