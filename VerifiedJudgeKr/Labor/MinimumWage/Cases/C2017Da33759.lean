import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2019-08-30 선고 2017다33759 (임금)

원문: precedent-kr `민사/대법원/대법원_2019-08-30_2017다33759.md` (sha256 `3fa8f1d16bb9ec47…`).
문장 대장: `docs/minwage6/ledger/2017다33759.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017Da33759

namespace I1

/-!
## 쟁점 2017다33759-1 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s9] 원문: "원심의 위와 같은 판단에 소정근로시간에 관한 법리를 오해한 잘못이 없다"

**미증명** (vocab_gap): 판결이 정한 것은 1주 44시간에서 환산한 월 191.2시간인데 World에는 1일 시간만 있고 1주·1개월 소정근로시간 필드와 목표가 없다. 합의가 무효인 경우의 쟁점이 아니어서 HoursConfirmed도 맞지 않는다. 주휴시간을 더하지 않는다는 부분만 증명했다. (weekToMonth 2640 = 963600/84분 = 약 191.19시간으로 판결의 값과 맞는다.)
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f1 : w.taxi = some true
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f2 : w.workFrom = some 20110401
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f3 : w.workTo = some 20121231
  /-- [s13] 원문: "피고는 전주시에서 일반택시운송사업을 하면서" -/
  f4 : w.region = some .city
  /-- [s13] 원문: "1일 총운송수입금 중 일정액을 피고에게 납부하게 하고 이를 제외한 나머지 운송수입금" -/
  f5 : w.fixedQuota = some true
  /-- [s14] 원문: "2008년 임금협정에 의하면 소정근로시간은 1일 7시간 20분" -/
  f6 : w.priorDayMin = some 440

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ e, EraIs w e ∧ ∀ c : Counted, divisor e c = c.schedMin := by
  refine ⟨.old, Or.inl ⟨_, hf.f3, by decide⟩, ?_⟩
  intro c
  unfold divisor
  split <;> simp_all

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    workFrom := some 20110401
    workTo := some 20121231
    region := some .city
    fixedQuota := some true
    priorDayMin := some 440 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다33759-2 — 보정용

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s28] 원문: "원고들의 이 사건 청구를 신의성실의 원칙에 반하는 권리행사로 볼 수 없다"

**미증명** (other): 순환: 신의칙 위반 여부가 다툰 점이고 그 평가를 전제로 받으면 결론을 되풀이한다. claimAllowed에 목표도 없다. 구두 합의는 앞으로의 임금을 잠정 유예하는 취지이고 규범적 구속력이 없다고 해석되었을 뿐이어서(s24), 이미 생긴 청구권의 포기를 뜻하는 w.waiver의 어느 값으로도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f1 : w.taxi = some true
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f2 : w.workFrom = some 20110401
  /-- [s20] 원문: "2011. 4. 1.부터 2012. 12. 31.까지 택시운전근로자로 근로를 제공하였다" -/
  f3 : w.workTo = some 20121231
  /-- [s13] 원문: "피고는 전주시에서 일반택시운송사업을 하면서" -/
  f4 : w.region = some .city
  /-- [s13] 원문: "1일 총운송수입금 중 일정액을 피고에게 납부하게 하고 이를 제외한 나머지 운송수입금" -/
  f5 : w.fixedQuota = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    workFrom := some 20110401
    workTo := some 20121231
    region := some .city
    fixedQuota := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2017Da33759
