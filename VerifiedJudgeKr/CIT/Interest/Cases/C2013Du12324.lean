import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2014-02-27 선고 2013두12324 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2013두12324.md` (sha256 `1ea2acd72efa0b69…`).
원심: 서울고등법원 2013-05-10 선고 2012누21620, precedent-kr `세무/하급심/서울고등법원_2013-05-10_2012누21620.md` (sha256 `92426f534a66d5df…`).
제1심: 서울행정법원 2012-06-08 선고 2011구합10973, precedent-kr `세무/하급심/서울행정법원_2012-06-08_2011구합10973.md` (sha256 `684a674800c47baf…`).
문장 대장: `docs/cit28/ledger/2013두12324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2013Du12324

namespace I1

/-!
## 쟁점 2013두12324-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s18] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: foreseen_demolition, purpose_restriction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 2003. 9. 2. 제1토지(이 사건 각 토지 면적의 약 98%에 달한다) 및 지상건물을 취득" -/
  f1 : w.acquired = some 20030902
  /-- [s12] 원문: "2003. 7. 25. 이 사건 도시계획조례의 변경이 이루어졌을" -/
  f2 : w.restrictedFrom = some 20030725
  /-- [s11] 원문: "원고는 2009. 1. 7. 주식회사 대한항공에 이 사건 각 토지를 양도" -/
  f3 : w.disposed = some 20090107
  /-- [s17] 원문: "이 사건 각 토지를 업무에 사용한 것으로 볼 수 없다" -/
  f4 : w.ground = .unused
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b9] 원문: "2008 사업연도(2008. 4. 1.부터 2009. 3. 31.까지)"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  f5 : w.fiscalYear = some 2008
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b40] 원문: "2003. 9. 2.2003. 10. 9."
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  f6 : w.demolishedOn = some 20031009
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b9] 원문: "2008 사업연도(2008. 4. 1.부터 2009. 3. 31.까지)"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  f7 : w.fiscalStart = some 20080401
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b9] 원문: "2008 사업연도(2008. 4. 1.부터 2009. 3. 31.까지)"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  f8 : w.fiscalEnd = some 20090331

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 각 토지를 업무에 사용한 것으로 볼 수 없다" -/
  a2 : ¬ w.directlyUsed
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b87] 원문: "유예기간 5년이 경과하도록 업무에 사용하지 아니하다가 그대로 양도하였으므로"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  a3 : w.gracePassed
  /-- [s12] 원문: "원고가 이 사건 각 토지를 취득할 당시 변경된 도시계획조례나 이 사건 변경고시에 의하여 건축이 금지되는 규모의 사옥을 신축할 목적이 있었다거나 이 사건 각 토지를 업무에 사용하기 위한 진지한 노력을 다하였다고 볼 수 없으므로" -/
  a4 : ¬ w.blocksPurpose
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b82] 원문: "건물 신축 목적으로 건물이 있는 토지를 취득할 경우 취득할 때 이미 철거를 예정하고 있으므로"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  a5 : w.demolitionForeseen
  /-- [제1심 서울행정법원 2012-06-08 선고 2011구합10973 · b85] 원문: "‘도시계획의 변경 등 정당한 사유로 인하여 업무에 사용하지 아니한 토지’에 해당한다고 볼 수 없으므로"
  상급심이 수긍함: [s18] "관련 규정과 법리 및 기록에 비추어 살펴보면, 원심의 이러한 판단은 정당한 것으로 수긍할 수 있고" -/
  a6 : ¬ w.justified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RealtyBody w ∧ ¬ Restricted w ∧ ¬ w.justified ∧ ¬ DemolitionExempt w := by
  refine ⟨?_, ?_, ha.a6, fun h => h.2.1 ha.a5⟩
  · simp only [RealtyBody, hf.f4]
    exact ⟨ha.a2, Or.inl ha.a3⟩
  · rintro ⟨_, h, _⟩
    exact ha.a4 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 20030902
    restrictedFrom := some 20030725
    disposed := some 20090107
    ground := .unused
    blocksPurpose := False
    directlyUsed := False
    gracePassed := True
    fiscalYear := some 2008
    fiscalStart := some 20080401
    fiscalEnd := some 20090331
    demolishedOn := some 20031009
    demolitionForeseen := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2013Du12324
