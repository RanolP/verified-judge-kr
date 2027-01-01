import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1995-09-29 선고 94다47261 (손해공제금지급)

원문: precedent-kr `민사/대법원/대법원_1995-09-29_94다47261.md` (sha256 `8e7d027bdaf16d6c…`).
문장 대장: `docs/broker33/ledger/94다47261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C94Da47261

namespace I1

/-!
## 쟁점 94다47261-1 — hold-out(사후 검증)

법원의 결론: 중개행위에 해당한다(책임의 다른 요건은 따로 본다)
[s12] 원문: "부동산중개업법 제19조 제1항 소정의 "중개업자가 중개행위를 함에 있어서" 거래당사자에게 재산상의 손해를 발생하게 한 경우에 해당한다"

**미증명** (vocab_gap): 순환: 매도인의 의뢰가 없는 허위 거래에서도 중개행위인지가 바로 다툼이어서, "다른 사람들 사이의 거래를 알선했다"를 사실로 받을 수 없다. 법원은 사회통념에 따른 객관적 판단으로 결론을 냈고 그것을 끌어낼 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고에게 위 대지가 싸게 나와 있으니 매수하라고 기망하여" -/
  f1 : w.object = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다47261-2 — hold-out(사후 검증)

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s21] 원문: "기록과 관계 법령에 의하면 원심의 인정 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: guarantee_659, pool_659, pool_is_guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고 협회가 운영하는 공제제도" -/
  f1 : w.defendant = some .association
  /-- [s11] 원문: "판시 금원을 편취한 것" -/
  f2 : w.misappropriated = some true
  /-- [s19] 원문: "위 공제약관에 공제가입자인 중개업자의 고의로 인한 사고의 경우까지 공제금을 지급하도록 규정되었다고" -/
  f3 : w.poolCoversIntent = some true
  /-- [s11] 원문: "원고에게 위 대지가 싸게 나와 있으니 매수하라고 기망하여 이에 속은 원고로부터" -/
  f4 : w.claimantColluded = some false

theorem holding (w : World) (hf : Findings w) : ¬ IntentDefense w := by
  rintro ⟨_, _, h | ⟨h, _⟩⟩
  · simp only [Art659Applies, associationCover, hf.f4] at h; cases h
  · rw [hf.f3] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    misappropriated := some true
    poolCoversIntent := some true
    claimantColluded := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C94Da47261
