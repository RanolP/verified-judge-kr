import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2015-10-28 선고 2014가단118718 (대여금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2015-10-28_2014가단118718.md` (sha256 `fa990dab244d6582…`).
문장 대장: `docs/corpnull429/ledger/2014가단118718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2014GaDan118718

namespace I1

/-!
## 쟁점 2014가단118718-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s31] 원문: "피고는 특별한 사정이 없는 한 상법 제530조의9 제1항에 따라 소외 회사의 원고에 대한 이 사건 각 채무를 연대하여 변제할 책임이 있으므로"

**미증명** (no_facts): 순환: 연대책임이 배제되지 않았다(¬ Limited)는 것을 보일 전제가 모두 다툰 점이다. 개별 최고는 했다는 증거가 없다고만 했고(s51, s52) 하지 않았다고 인정하지 않았다. 대손상각으로 예측하지 못한 손해의 우려가 없다는 주장(noSurprise)은 배척된 다툰 점이다(s48). 회사가 원고를 알고 있었다는 인정 구절과, 계약서에 책임 제한이 적혀 있는지에 관한 판단도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "그 분할된 부분을 피고가 분할합병하며" -/
  f1 : w.respondent = some .recipient
  /-- [s14] 원문: "소외 회사는 2009. 3.경 위 각 가), 나) 채무(이하 ‘이 사건 각 채무’라고 한다)의 기한의 이익을 상실하였고" -/
  f2 : w.debtBefore = some true
  /-- [s28] 원문: "피고는 2009. 12. 30. 분할합병 등기를 마쳤다" -/
  f3 : w.splitOn = some 20091230
  /-- [s28] 원문: "임시주주총회를 개최하여 이 사건 분할합병계약을 승인하는 결의를 하였고" -/
  f4 : w.route = some .resolution
  /-- [s50] 원문: "분할합병공고를 한 사실이 인정된다" -/
  f5 : w.publicNotice = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true
    splitOn := some 20091230
    route := some .resolution
    publicNotice := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014가단118718-2 — hold-out(사후 검증)

법원의 결론: 소멸시효가 완성되지 않았다
[s55] 원문: "이 사건 소는 그로부터 5년이 경과하기 전인 2014. 6. 2. 제기되었음이 기록상 명백하므로, 소멸시효는 완성되지 않았다"

**미증명** (rule_conflict): 법원은 수혜회사의 채무가 별개의 채무라며 시효를 분할합병 등기일(2009. 12. 30.)부터 셌다. 규칙(RunsFrom)은 2016다34687·2017다213197에 따라 분할 전 회사 채무의 기산점·기간을 그대로 쓴다. 법원이 인정한 대로 각 채권의 이행기가 2009. 3.경이면 그달 어느 날부터 5년을 세어도 2014. 3. 말에는 끝나 2014. 6. 2.의 소는 기간을 넘기므로, 규칙으로는 NotPrescribed가 나오지 않고 중단이 없으면 시효가 완성된다. 이행기의 일(日)이 적혀 있지 않아 반대 결론을 정리로 만들지는 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s55] 원문: "이 사건 소는 그로부터 5년이 경과하기 전인 2014. 6. 2. 제기되었음이 기록상 명백하므로" -/
  f1 : w.suitOn = some 20140602
  /-- [s28] 원문: "피고는 2009. 12. 30. 분할합병 등기를 마쳤다" -/
  f2 : w.splitOn = some 20091230

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suitOn := some 20140602
    splitOn := some 20091230 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2014GaDan118718
