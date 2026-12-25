import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-07-28 선고 2020도8336 (명예훼손·모욕)

원문: precedent-kr `형사/대법원/대법원_2022-07-28_2020도8336.md` (sha256 `d1b7d91de55460d1…`).
문장 대장: `docs/defamation/ledger/2020도8336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do8336

namespace I1

/-!
## 쟁점 2020도8336-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s40] 원문: "원심판결에는 명예훼손죄와 모욕죄의 공연성에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

**미증명** (vocab_gap): s31은 전파가능성의 인식·용인을 '단정하기 어렵다'고 한 판단이다. 인식·용인은 `intent` 에 들어가지만, 이 판단은 증명의 부재라 `¬ w.intent` 로 옮기지 않았다(rules_notes 3). s38의 객관적 전파가능성도 증거 부족과 '높지 않다고 볼 여지'에 그치고, 증명의 부재를 적는 술어가 없어 `¬ spreadLikely` 로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "공소외 1 한 사람에게만 한 것이다" -/
  f1 : w.reach = some .few

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020도8336-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s40] 원문: "원심판결에는 명예훼손죄와 모욕죄의 공연성에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

**미증명** (vocab_gap): s31은 전파가능성의 인식·용인을 '단정하기 어렵다'고 한 판단이다. 인식·용인은 `intent` 에 들어가지만, 이 판단은 증명의 부재라 `¬ w.intent` 로 옮기지 않았다(rules_notes 3). s38의 객관적 전파가능성도 증거 부족과 '높지 않다고 볼 여지'에 그치고, 증명의 부재를 적는 술어가 없어 `¬ spreadLikely` 로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "공소외 1 한 사람에게만 한 것이다" -/
  f1 : w.reach = some .few

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2020Do8336
