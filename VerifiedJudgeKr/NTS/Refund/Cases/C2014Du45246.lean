import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2016-07-14 선고 2014두45246 (종합소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-07-14_2014두45246.md` (sha256 `de7b6f7b514fe21c…`).
문장 대장: `docs/nts45/ledger/2014두45246.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2014Du45246

namespace I1

/-!
## 쟁점 2014두45246-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "원심의 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 2012. 10. 31. 소득금액변동분 익금산입에 불복한다는 이유로 2002년 내지 2010년 귀속 종합소득세 수정신고세액 합계 4,199,883,939원을 2,024,730,882원으로 감액경정하여 줄 것을 청구하였으나" -/
  f1 : w.claimant = .taxpayer
  /-- [s13] 원문: "원고는 당초 2002년 내지 2010년 귀속 종합소득세 신고서를 법정신고기한 내에 제출하였는데" -/
  f2 : w.filing = some .onTime
  /-- [s13] 원문: "원고는 2012. 10. 31. 소득금액변동분 익금산입에 불복한다는 이유로 2002년 내지 2010년 귀속 종합소득세 수정신고세액 합계 4,199,883,939원을 2,024,730,882원으로 감액경정하여 줄 것을 청구하였으나" -/
  f3 : w.claimDate = some 20121031
  /-- [s13] 원문: "감액경정하여 줄 것을 청구하였으나" -/
  f4 : w.subject = .tax

theorem holding (w : World) (hf : Findings w) : Standing1 w := by
  have _ := hf.f3
  have _ := hf.f4
  exact Or.inl ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filing := some .onTime
    claimDate := some 20121031 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2014Du45246
