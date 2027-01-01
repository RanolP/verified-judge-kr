import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 부산고등법원 2008-05-09 선고 2007라298 (가압류취소)

원문: precedent-kr `민사/하급심/부산고등법원_2008-05-09_2007라298.md` (sha256 `980fdb1ed68e1ceb…`).
문장 대장: `docs/prov288/ledger/2007라298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2007Ra298

namespace I1

/-!
## 쟁점 2007라298-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s46] 원문: "제소기간 도과를 이유로 이 사건 가압류결정의 취소를 구하는 신청인의 이 사건 신청은 이유 없어"

이 판결이 스스로 세운 법리로 증명함: short_order_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "제소기간 도과를 이유로 이 사건 가압류결정의 취소를 구하는 신청인의 이 사건 신청" -/
  f1 : w.ground = some .order
  /-- [s41] 원문: "제소기간을 10일로 정한" -/
  f2 : w.orderDays = some 10
  /-- [s18] 원문: "그 제소명령이 2007. 8. 22. 피신청인에게 송달되었다" -/
  f3 : w.orderServed = some 20070822
  /-- [s44] 원문: "2007. 9. 6. 본안의 소를 제기한 점" -/
  f4 : w.suitOn = some 20070906
  /-- [s44] 원문: "피신청인은 위 법원에서 정한 제소기간을 불과 5일 지난 후인 2007. 9. 6. 본안의 소를 제기한 점" -/
  f5 : w.suer = some .creditor
  /-- [s16] 원문: "신청인의 현도종합건설 주식회사에 대한 별지 목록 기재 채권을 가압류한다는 결정" -/
  f6 : w.form = some .decision
  /-- [m1] 원문: "민사집행법 제287조" -/
  f7 : w.citedAct = some .execution

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "제소기간을 2주 미만으로 정하여야 할 특별한 사정을 발견할 수도 없는 점" -/
  a1 : ¬ w.exceptional

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ CancelGround w := by
  simp only [CancelGround, hf.f1]
  rintro (⟨_, h, _⟩ | ⟨h, _⟩)
  · simp [ValidOrder, hf.f2, ha.a1] at h
  · simp [OldOrderRegime, hf.f7] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderDays := some 10
    orderServed := some 20070822
    suitOn := some 20070906
    suer := some .creditor
    form := some .decision
    citedAct := some .execution
    exceptional := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2007Ra298
