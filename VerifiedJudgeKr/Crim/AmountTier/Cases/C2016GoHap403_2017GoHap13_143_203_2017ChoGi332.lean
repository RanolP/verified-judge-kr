import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 울산지방법원 2017-09-22 선고 2016고합403_2017고합13_143_203_2017초기332 (특정경제범죄가중처벌등에관한법률위반(횡령)·범죄수익은닉의규제및처벌등에관한법률위반·업무상횡령·횡령·사기·사문서위조·위조사문서행사·배상명령신청)

원문: precedent-kr `형사/하급심/울산지방법원_2017-09-22_2016고합403_2017고합13_143_203_2017초기332.md` (sha256 `91fec043179e2453…`).
문장 대장: `docs/agg3/ledger/2016고합403_2017고합13_143_203_2017초기332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2016GoHap403_2017GoHap13_143_203_2017ChoGi332

namespace I1

/-!
## 쟁점 2016고합403_2017고합13_143_203_2017초기332-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s59] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항(피해자 공소외 1 주식회사에 대한 업무상횡령의 점, 포괄하여)"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s59] 원문: "형법 제356조, 제355조 제1항(피해자 공소외 1 주식회사에 대한 업무상횡령의 점" -/
  f2 : w.base = some .embezzlement
  /-- [s12] 원문: "합계 1,408,552,953원을 마음대로 개인적인 용도에 사용하여 이를 횡령하였다" -/
  f3 : w.acts = [⟨.cash 1408552953, .self, none, none, none⟩]
  /-- [s12] 원문: "합계 1,408,552,953원을 마음대로 개인적인 용도에 사용하여 이를 횡령하였다" -/
  f4 : w.exhaustive = true
  /-- [s59] 원문: "업무상횡령의 점, 포괄하여" -/
  f5 : w.multi = some true
  /-- [s59] 원문: "피해자 공소외 1 주식회사에 대한" -/
  f6 : w.victimsDiffer = some false
  /-- [s12] 원문: "2014. 7.경에서 2014. 9.경 사이" -/
  f7 : w.startedNotBefore = some 20140701
  /-- [s12] 원문: "2016. 1. 4.경 144,880,000원을" -/
  f8 : w.endedNotBefore = some 20160104
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.endedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.lowerOn = none
  /-- [m1] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2016. 1. 6. 법률 제13719호로 개정되기 전의 것) 제3조 제1항 제2호" -/
  f11 : w.citedOldBefore = some 20160106

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이를 횡령하였다" -/
  a1 : w.baseCrime
  /-- [s12] 원문: "위 정산금을 개인적인 용도로 사용하기로 마음먹고" -/
  a2 : w.singleIntent
  /-- [s12] 원문: "마음대로 개인적인 용도에 사용하여" -/
  a3 : w.sameMethod

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1408552953, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    exact ⟨Or.inr ⟨hf.f5, Or.inr ⟨ha.a2, ha.a3, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨_, Or.inr hf.f7, by simp only [coveredFrom, hf.f1, hf.f2, created]; decide⟩),
      by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value] <;> decide⟩
  · simp only [Applies, hf.f1, hf.f9, hf.f8, hf.f10, hf.f11]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 1408552953, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    startedNotBefore := some 20140701
    endedNotBefore := some 20160104
    endedOn := none
    lowerOn := none
    citedOldBefore := some 20160106
    baseCrime := True
    singleIntent := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2016GoHap403_2017GoHap13_143_203_2017ChoGi332
