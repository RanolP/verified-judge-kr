import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2020-06-25 선고 2019도3757 (공인중개사법위반)

원문: precedent-kr `형사/대법원/대법원_2020-06-25_2019도3757.md` (sha256 `d75c57739daefdaf…`).
문장 대장: `docs/broker33/ledger/2019도3757.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2019Do3757

namespace I1

/-!
## 쟁점 2019도3757-1 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s28] 원문: "중개대상물인 ‘건축물’에 해당하고, 이 사건 분양권의 매매를 알선하는 것은 중개행위에 해당한다"

**미증명** (no_facts): 법원이 결론을 낸 것은 분양권 매매알선이 중개대상물의 중개라는 점이고 죄의 성립은 환송심에 맡겼다. 명의자인 피고인 2·4가 다른 사람의 중개업무를 알고 하게 했다는 사실은 공소사실에만 있어 전제로 쓰지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "피분양자로 당첨되었고, 2015. 10. 2. (단지명 생략)(동·호수 생략)를 배정받았다" -/
  f1 : w.object = some .designatedUnit
  /-- [s25] 원문: "피고인 3(피고인 2 명의 사용)의 순차 중개로" -/
  f2 : w.dealRole = some .intermediary
  /-- [s25] 원문: "순차 중개로 2015. 10. 17. 공소외 4에게 이 사건 분양권을 매도하였다" -/
  f3 : w.stage = some .forming
  /-- [s25] 원문: "2015. 10. 17. 공소외 4에게 이 사건 분양권을 매도하였다" -/
  f4 : w.actDate = some 20151017

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.object = some .designatedUnit ∧ BrokerageAct w := by
  exact ⟨hf.f1, brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming
    actDate := some 20151017 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019도3757-2 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s33] 원문: "‘관계 법령에서 양도·알선 등이 금지된 부동산의 분양·임대 등과 관련 있는 증서 등’의 의미에 관한 법리를 오해한 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "공인중개사법 제33조 제5호의 ‘관계 법령에서 양도 등이 금지된 부동산의 분양과 관련 있는 증서 등’" -/
  f1 : w.charge = some .bannedPaper
  /-- [s24] 원문: "피분양자로 당첨되었고, 2015. 10. 2. (단지명 생략)(동·호수 생략)를 배정받았다" -/
  f2 : w.object = some .designatedUnit

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  simp only [Violation, hf.f1, hf.f2]
  exact fun h => h.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .bannedPaper
    object := some .designatedUnit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019도3757-3 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s36] 원문: "공인중개사법 위반죄의 성립에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 없다"

**미증명** (rule_gap): 무등록 중개업자로부터 중개를 의뢰받은 행위의 금지가 규칙의 Charge에 없다. 판결문도 범죄의 증명이 없다는 결론만 적고 사실을 적지 않는다.
-/

end I3

end VJK.Civil.Brokerage.Cases.C2019Do3757
