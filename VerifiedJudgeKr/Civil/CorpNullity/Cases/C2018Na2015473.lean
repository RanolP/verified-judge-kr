import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2018-12-07 선고 2018나2015473 (신주발행무효청구)

원문: precedent-kr `민사/하급심/서울고등법원_2018-12-07_2018나2015473.md` (sha256 `eadd88765902fc2d…`).
문장 대장: `docs/corpnull429/ledger/2018나2015473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2018Na2015473

namespace I1

/-!
## 쟁점 2018나2015473-1 — hold-out(사후 검증)

법원의 결론: 원고적격이 없다
[s34] 원문: "신주발행무효의 소를 제기할 수 있는 당사자적격이 없다"

**미증명** (rule_conflict): 법원은 원고가 질권 실행으로 주식을 취득하지 못해 주주가 아니라는 이유로 신주발행무효의 소의 당사자적격이 없다고 했다. 그런데 같은 판결이 부존재확인 청구 부분에서 원고가 2017. 5. 30.부터 피고의 사내이사로 재직해 왔다고 인정했고, 규칙(제429조)은 이사에게도 원고적격을 주므로 이 사실에서는 Standing w가 나온다. 법원은 이사 지위에 기한 적격을 따로 판단하지 않았다. 주주가 아니라는 점만 놓고 보아도 그것이 다툰 점에 대한 결론이어서 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "신주 8만 주를 발행하여 제3자 배정방식으로" -/
  f1 : w.act = some .shares
  /-- [s35] 원문: "원고의 신주발행무효 청구 부분은" -/
  f2 : w.form = some .nullity
  /-- [s56] 원문: "원고는 2017. 5. 30.부터 피고의 사내이사로 재직해 오고 있고" -/
  f3 : w.plaintiff = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nullity
    plaintiff := some .director }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018나2015473-2 — hold-out(사후 검증)

법원의 결론: 발행의 실체가 있어 부존재가 아니다
[s69] 원문: "원고의 신주발행 부존재확인 청구도 받아들일 수 없다"

**미증명** (no_facts): 순환: 신주발행이 부존재한다고 볼 정도의 중대한 하자가 있는지(graveDefect)가 바로 다툰 점이다. 또 발행의 실체에 필요한 납입은 가수금채권과의 상계가 있었는지를 다투었고, 발행 등기를 했다는 인정은 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "신주 8만 주를 발행하여 제3자 배정방식으로" -/
  f1 : w.act = some .shares
  /-- [s57] 원문: "이 사건 신주발행의 부존재확인을 구할 법률상 이익이 있다" -/
  f2 : w.form = some .nonexistence

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nonexistence }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2018Na2015473
