import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2005-04-22 선고 2004구단5945 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2005-04-22_2004구단5945.md` (sha256 `7a870ab5b3c09253…`).
문장 대장: `docs/pit_onehouse/ledger/2004구단5945.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004GuDan5945

namespace I1

/-!
## 쟁점 2004구단5945-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s58] 원문: "이 사건 아파트는 사업계획승인일 현재 그 보유기간이 1년이 경과되지 아니하여 구 소득세법시행령 제154조 제1항이 정한 1세대 1주택의 요건을 갖추지 못하였다 할 것이므로 이 사건 입주권은 양도소득세가 비과세되는 1가구 1주택의 양도로 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: first_approval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m1] 원문: "구 소득세법시행령(2002. 3. 30. 대통령령 제17555호로 개정되기 전의 것) 제154조 제1항, 제8항, 제155조 제16항, 제17항 제1호" -/
  f2 : w.decreeBefore = some 17555
  /-- [s12] 원문: "원고는 2002. 2. 14. 소외 2에게 위 삼성래미안 아파트의 입주자로 선정된 지위(이하 '이 사건 입주권'이라 한다)를 480,000,000원에 양도하면서" -/
  f3 : w.subject = .memberRight
  /-- [s12] 원문: "원고는 2002. 2. 14. 소외 2에게 위 삼성래미안 아파트의 입주자로 선정된 지위(이하 '이 사건 입주권'이라 한다)를 480,000,000원에 양도하면서" -/
  f4 : w.transfer = some 20020214
  /-- [s9] 원문: "원고는 1999. 9. 2. 소외 1로부터 서울 송파구 문정동 1 문정주공아파트 (동, 호수 생략) 13평형 아파트(이하 '이 사건 아파트'라 한다)를 135,000,000원에 매수하기로 하는 매매계약을 체결한 후" -/
  f7 : w.rebuilt = false
  /-- [s10] 원문: "2000. 9. 6. 송파구청으로부터 그 사업계획의 승인을 받고" -/
  f5 : w.approval = some 20000906
  /-- [s9] 원문: "1999. 10. 9. 잔금으로 8,000만 원을 각 지급하였다" -/
  f8 : w.settledIn = some 19991009

theorem holding (w : World) (hf : Findings w) : PaidFirst w.settledIn w.regIn → ¬ OneHouse w.timedIn := by
  intro hp
  have hq : w.timedIn.acquired = some 19991009 := settleDate_of_paidFirst hf.f8 hp
  have hd : w.timedIn.decreeBefore = some 17555 := hf.f2
  have hs : w.timedIn.subject = .memberRight := hf.f3
  have ht : w.timedIn.transfer = some 20020214 := hf.f4
  have hap : w.timedIn.approval = some 20000906 := hf.f5
  have hb : w.timedIn.rebuilt = false := hf.f7
  generalize w.timedIn = v at *
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hy⟩
  simp [RefDate, On, Off, hd, hs, ht, hap] at hr
  subst hr
  simp [PeriodBy, On, Off, HoldBy, plusYears, hd, ht, hb, hq] at hy

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17555
    subject := .memberRight
    transfer := some 20020214
    approval := some 20000906
    settledIn := some 19991009 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2004GuDan5945
