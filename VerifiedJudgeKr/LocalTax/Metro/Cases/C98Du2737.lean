import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1998-04-24 선고 98두2737 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-04-24_98두2737.md` (sha256 `e276201e964a0122…`).
문장 대장: `docs/metro13/ledger/98두2737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C98Du2737

namespace I1

/-!
## 쟁점 98두2737-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "원고 회사의 지점에 해당한다는 이유로 원고 회사에 대하여 등록세 및 그에 따른 교육세를 중과세한 이 사건 부과처분이 적법하다고 판단하였는바, 기록 및 앞에서 본 법리에 비추어 볼 때 원심의 이러한 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: branch_staff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 회사의 지점에 해당한다는 이유로 원고 회사에 대하여 등록세 및 그에 따른 교육세를 중과세한 이 사건 부과처분" -/
  f1 : w.basis = .metroCorp
  /-- [s9] 원문: "등록세 및 그에 따른 교육세를 중과세한 이 사건 부과처분" -/
  f2 : w.tax = .registration
  /-- [s9] 원문: "원고 회사의 지점에 해당한다는 이유로" -/
  f3 : w.eventKind = .branch
  /-- [s9] 원문: "1993. 7. 22. 대구에 있는 이 사건 토지를 취득하여 소유권이전등기를 마친 다음" -/
  f4 : w.propPlace = some .daegu
  /-- [s9] 원문: "1993. 7. 22. 대구에 있는 이 사건 토지를 취득하여 소유권이전등기를 마친 다음" -/
  f5 : w.regDate = some 19930722
  /-- [s9] 원문: "대구에 있는 이 사건 토지를 취득하여 소유권이전등기를 마친 다음 그 지상에 주유소, 소매점, 사무실 용도의 이 사건 3층 건물을 신축하여" -/
  f6 : w.eventPlace = some .daegu
  /-- [s9] 원문: "원고 회사는 1994. 10. 20. 원고 명의로 사업자등록을 마치고 위 주유소 등을 운영함에 있어서" -/
  f7 : w.branchRegistered = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.branchIsMovedHq = none
  /-- [s9] 원문: "원고 회사는 매일 소외 회사로부터 판매대금과 수금된 임대관리비 등을 송금받음과 아울러 그 내역을 보고받으며, 그 수금상황을 월말에 합계하여 적정성 여부를 검토한 다음 소외 회사에게 위탁관리수수료를 지급하고" -/
  f9 : w.officeFacts = some .supervised
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.branchMoved = none

theorem holding (w : World) (hf : Findings w) : TriggerMet w := by
  simp only [TriggerMet, hf.f3]
  refine ⟨⟨.daegu, hf.f6, ?_, Or.inr ⟨19930722, ?_, by decide⟩⟩, ⟨by simp [hf.f9], Or.inl hf.f7⟩, by simp [MovedHqNotBranch, hf.f8], by simp [MovedBranchNotNew, hf.f10]⟩
  · intro ⟨_, ht⟩
    rw [hf.f2] at ht
    cases ht
  · simp [taxDate, hf.f2, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    propPlace := some .daegu
    regDate := some 19930722
    eventKind := .branch
    eventPlace := some .daegu
    branchRegistered := some true
    officeFacts := some .supervised }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C98Du2737
