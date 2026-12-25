import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2020-04-09 선고 2017두50492 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-09_2017두50492.md` (sha256 `c2b2b1d7af1e737d…`).
문장 대장: `docs/nts81/ledger/2017두50492.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2017Du50492

namespace I2

/-!
## 쟁점 2017두50492-2 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s34] 원문: "2013년 세무조사 중 2007 사업연도 법인세에 관한 부분은"

이 판결이 스스로 세운 법리로 증명함: multi_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "‘2개 이상의 과세기간과 관련하여 잘못이 있는 경우’에 해당하므로" -/
  f1 : w.reauditRaised = some [.multiPeriod]
  /-- [s30] 원문: "2007 내지 2010 사업연도에 지출한 폐석회처리공사 비용을 손금 처리하였다" -/
  f2 : 2007 ∈ w.errorPeriods
  /-- [s30] 원문: "2007 내지 2010 사업연도에 지출한 폐석회처리공사 비용을 손금 처리하였다" -/
  f3 : 2008 ∈ w.errorPeriods

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "후속조치, 즉 복구손실충당금의 설정 및 매 사업연도 폐석회처리공사 비용 지출과 함께 하나의 행위가 되어 부당 손금 처리의 원인이 되었다고 볼 수 있다" -/
  a1 : w.oneCauseDecided
  /-- [s40] 원문: "폐석회처리공사 비용이 토지의 자본적 지출에 해당한다고 볼 만한 구체적인 자료를 확보하여 2013년 세무조사 중 2007 사업연도에 대한 조사를 개시하였다고 보인다" -/
  a2 : w.concreteAtStart

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ReauditDefect w := by
  refine not_reaudit_of_excepted w ⟨_, hf.f1, .multiPeriod, by simp, ?_, ha.a1, ha.a2⟩
  exact ⟨2007, hf.f2, 2008, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reauditRaised := some [.multiPeriod]
    errorPeriods := [2007, 2008]
    oneCauseDecided := True
    concreteAtStart := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2017Du50492
