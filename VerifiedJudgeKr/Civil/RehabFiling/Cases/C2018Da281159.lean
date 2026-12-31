import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2019-03-14 선고 2018다281159 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2019-03-14_2018다281159.md` (sha256 `8f9f8a35e9d60831…`).
원심: 서울고등법원 2018-10-05 선고 2018나2021492, precedent-kr `민사/하급심/서울고등법원_2018-10-05_2018나2021492.md` (sha256 `6bf44251ce2d25a3…`).
제1심: 서울중앙지방법원 2018-04-04 선고 2016가합534601, precedent-kr `민사/하급심/서울중앙지방법원_2018-04-04_2016가합534601.md` (sha256 `45d8c1c01986a9f5…`).
문장 대장: `docs/rehab152/ledger/2018다281159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2018Da281159

namespace I1

/-!
## 쟁점 2018다281159-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s21] 원문: "위 면책된 회생채권의 존부나 효력이 다투어지고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2017. 1. 26. 원고에 대한 회생절차가 개시되고" -/
  f1 : w.commence = some 20170126
  /-- [s16] 원문: "회생계획인가결정을 거쳐" -/
  f2 : w.confirmed = some true
  /-- [s14] 원문: "원고는 2013. 6. 30.경 이 사건 공사를 완료하였는데" -/
  f3 : w.cause = some .finishedWork
  /-- [s17] 원문: "회생채권 신고기간 내에 원고에 대한 하자보수에 갈음하는 손해배상채권 및 하자로 인한 손해배상채권에 관하여 채권신고를 한 바 없고" -/
  f4 : w.filedInPeriod = some false
  /-- [s17] 원문: "그 각 손해배상채권이 회생채권자 목록에 기재되지 않은 채" -/
  f5 : w.listed = some false
  /-- [s16] 원문: "2018. 5. 24. 회생절차가 종결되었다" -/
  f6 : w.terminatedOn = some 20180524
  /-- [s14] 원문: "원고는 2013. 6. 30.경 이 사건 공사를 완료하였는데" -/
  f7 : ∃ d, w.causeOn = some d ∧ d < 20170126
  /-- [제1심 서울중앙지방법원 2018-04-04 선고 2016가합534601 · b27] 원문: "피고가 회생채권에 해당하는 위 각 손해배상채권을 회생채권으로 신고하지 않았고, 그 채권이 회생채권자목록에 기재되지 않은 상태로 회생계획인가결정이 내려진 사실"
  상급심에서 파기·배척되지 않음: 제1심이 인정사실(b14)을 받아 적은 문장이고 원심이 고치지 않고 인용했다(a11, 고친 곳은 라항과 확인의 이익뿐이다). 대법원도 신고기간 내 미신고와 목록에 없는 채 인가된 사실을 적고(s17) 면책을 전제로 판단했다(s21). -/
  f8 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.filedOn = none

theorem holding (w : World) (hf : Findings w) : ForfeitBase w := by
  obtain ⟨d, hd, hlt⟩ := hf.f7
  refine ⟨hf.f2, ?_, Or.inr hf.f5, Or.inl ?_⟩
  · simp only [Rehab118, hf.f3, CauseBefore, hd, hf.f1]
    exact Or.inl hlt
  · simp only [NotFiled, hf.f9, hf.f8]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20170126
    confirmed := some true
    cause := some .finishedWork
    causeOn := some 20130630
    filedInPeriod := some false
    listed := some false
    terminatedOn := some 20180524
    filed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2018Da281159
