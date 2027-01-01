import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2018-07-11 선고 2016다9261 (임금등ㆍ부당이득금반환(이른바 도급제 방식의 근로계약을 체결한 택시운전근로자들이 최저임금법 특례 조항에 따른 최저임금의 지급을 구한 사건))

원문: precedent-kr `민사/대법원/대법원_2018-07-11_2016다9261_9278.md` (sha256 `a8366fdbddfa837f…`).
원심: 서울고등법원 2016-01-15 선고 2015나18857, precedent-kr `민사/하급심/서울고등법원_2016-01-15_2015나18857_본소_2015나28977_반소.md` (sha256 `2d4a3b0dcaf4cdd2…`).
문장 대장: `docs/minwage6/ledger/2016다9261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2016Da9261

namespace I1

/-!
## 쟁점 2016다9261-1 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s19] 원문: "원고들이 가져간 초과운송수입금은 이 사건 특례 조항에서 정한 ‘생산고에 따른 임금’으로 보아야 하므로"

이 판결이 스스로 세운 법리로 증명함: fare_is_output
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "운송수입금에서 사납금을 회사에 납입하고 남은 초과운송수입금만을 가져가기로 하는" -/
  f1 : w.item = some ⟨.output, none, none⟩
  /-- [s15] 원문: "소속 택시운전근로자들에게" -/
  f2 : w.taxi = some true
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a27] 원문: "동두천시에 소재하는 피고는"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. 대법원도 피고 사업장에 2010. 7. 1.부터 특례조항이 적용된다고 하였다(s15). -/
  f3 : w.region = some .city
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a29] 원문: "원고들이 2011. 3.부터 2014. 5.까지 각 해당 월에 지급받을 수 있었던 최저임금"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. -/
  f4 : w.workFrom = some 20110301

theorem holding (w : World) (hf : Findings w) : ItemExcluded w := by
  exact ⟨_, hf.f1, Or.inl ⟨⟨hf.f2, _, _, hf.f3, hf.f4, by decide⟩, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.output, none, none⟩
    taxi := some true
    region := some .city
    workFrom := some 20110301 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016다9261-2 — 보정용

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s19] 원문: "피고는 원고들에게 이를 제외한 최저임금액 이상의 고정급을 임금으로 지급할 의무가 있다"

이 판결이 스스로 세운 법리로 증명함: fare_is_output
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "운송수입금에서 사납금을 회사에 납입하고 남은 초과운송수입금만을 가져가기로 하는" -/
  f1 : w.onlyOutput = some true
  /-- [s15] 원문: "소속 택시운전근로자들에게" -/
  f2 : w.taxi = some true
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a27] 원문: "동두천시에 소재하는 피고는"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. 대법원도 피고 사업장에 2010. 7. 1.부터 특례조항이 적용된다고 하였다(s15). -/
  f3 : w.region = some .city
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a29] 원문: "원고들이 2011. 3.부터 2014. 5.까지 각 해당 월에 지급받을 수 있었던 최저임금"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. -/
  f4 : w.workFrom = some 20110301
  /-- [s18] 원문: "2010. 10. 11. 입사한 원고 1과 2012. 4. 8. 입사한 원고 2도 피고와 도급제 방식의 근로계약을 체결하였다" -/
  f5 : w.employed = some true

theorem holding (w : World) (hf : Findings w) : OwesGap w ∧ NoCountable w := by
  have hn : NoCountable w := Or.inr ⟨hf.f1, hf.f2, _, _, hf.f3, hf.f4, by decide⟩
  exact ⟨⟨Or.inl hf.f5, Or.inl hn⟩, hn⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyOutput := some true
    taxi := some true
    region := some .city
    workFrom := some 20110301
    employed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016다9261-3 — 보정용

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s20] 원문: "정의관념에 비추어 용인될 수 없는 정도에 해당한다거나 신의칙을 우선하여 적용하는 것을 수긍할 만한 특별한 사정이 있는 경우에 해당한다고 보기도 어렵다"

**미증명** (other): 순환: 신의칙 위배 여부가 다툰 점이고, 제반 사정을 종합한 평가여서 사실에서 끌어내는 규칙이 없다. 그 평가를 전제로 받으면 결론을 되풀이한다. rules.json의 claimAllowed에도 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 소속 택시운전근로자들에게 생산고에 따른 임금을 제외한 고정급만으로 최저임금액 이상의 임금을 지급해야 했다" -/
  f1 : w.taxi = some true
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a27] 원문: "동두천시에 소재하는 피고는"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. 대법원도 피고 사업장에 2010. 7. 1.부터 특례조항이 적용된다고 하였다(s15). -/
  f2 : w.region = some .city
  /-- [원심 서울고등법원 2016-01-15 선고 2015나18857 · a29] 원문: "원고들이 2011. 3.부터 2014. 5.까지 각 해당 월에 지급받을 수 있었던 최저임금"
  상급심에서 파기·배척되지 않음: 원심 판결문의 이 부분은 상고이유로 다투어지지 않았고, 대법원은 신의칙 판단만 파기하였다. -/
  f3 : w.workFrom = some 20110301
  /-- [s17] 원문: "운송수입금에서 사납금을 회사에 납입하고 남은 초과운송수입금만을 가져가기로 하는" -/
  f4 : w.fixedQuota = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    workFrom := some 20110301
    fixedQuota := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2016Da9261
