import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2020-09-03 선고 2015다236028 (임대차보증금ㆍ임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2020-09-03_2015다236028_236035.md` (sha256 `5f1297dfaab12e62…`).
문장 대장: `docs/rehab152/ledger/2015다236028.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2015Da236028

namespace I1

/-!
## 쟁점 2015다236028-1 — 보정용

법원의 결론: 실권되지 않았다
[s25] 원문: "이 사건 임대차보증금반환채권은 채무자회생법 제251조의 규정에도 불구하고 원고에 대한 위 회생계획인가에 의하여 실권되지 않는다고 판단하였다"

**미증명** (other): 순환: 관리인이 채권을 알았거나 쉽게 알 수 있었는지(trusteeKnew, s20)가 상고이유로 다투어진 핵심이다(s19~s21). 그 판단을 전제로 받으면 나머지 요건은 다툼 없는 사실이어서 결론이 바로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "법인회생 신청을 하여 2013. 1. 18. 회생절차개시결정을 받은 데 이어" -/
  f1 : w.act = .drba
  /-- [s10] 원문: "원고는 2012. 12. 17. 서울중앙지방법원 2012회합258호로 법인회생 신청을 하여" -/
  f2 : w.petition = some 20121217
  /-- [s10] 원문: "2013. 1. 18. 회생절차개시결정을 받은 데 이어" -/
  f3 : w.commence = some 20130118
  /-- [s10] 원문: "2013. 7. 23. 회생계획인가결정을 받았고" -/
  f4 : w.confirmed = some true
  /-- [s10] 원문: "위 회생절차는 2013. 12. 13. 종결되었다" -/
  f5 : w.terminatedOn = some 20131213
  /-- [s9] 원문: "임차하면서 그날 원고에게 위 임대차보증금을 지급하였고" -/
  f6 : w.cause = some .contract
  /-- [s9] 원문: "2011. 4. 18. 원고(반소피고, 이하 ‘원고’라고 한다)로부터 원고 소유의 이 사건 상가를 임대차보증금 50,000,000원" -/
  f7 : w.causeOn = some 20110418
  /-- [s11] 원문: "원고의 관리인은 회생채권자 목록에 피고 등의 임대차보증금반환채권(이하 ‘이 사건 임대차보증금반환채권’이라고 한다)을 기재하지 아니하였고" -/
  f8 : w.listed = some false
  /-- [s11] 원문: "개별적인 통지를 받지 못하는 등으로 회생절차에 관하여 알지 못함으로써 회생계획안 심리를 위한 관계인집회가 끝날 때까지 채권신고를 하지 못하였다" -/
  f9 : w.unaware = some true
  /-- [s11] 원문: "회생계획안 심리를 위한 관계인집회가 끝날 때까지 채권신고를 하지 못하였다" -/
  f10 : w.filed = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.trusteeKnew → DueProcess w := by
  intro hk
  exact ⟨hf.f1, hf.f9, Or.inl hk, hf.f8⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    petition := some 20121217
    commence := some 20130118
    confirmed := some true
    terminatedOn := some 20131213
    cause := some .contract
    causeOn := some 20110418
    listed := some false
    unaware := some true
    filed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2015Da236028
