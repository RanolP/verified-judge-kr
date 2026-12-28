import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1988-04-25 선고 87므73 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_1988-04-25_87므73.md` (sha256 `0bba5a79464576eb…`).
문장 대장: `docs/parent847/ledger/87므73.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C87Meu73

namespace I1

/-!
## 쟁점 87므73-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s14] 원문: "친생자관계 부존재확인심판을 구할 수는 없다 할 것이며"

이 판결이 스스로 세운 법리로 증명함: presumption_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "법률상 부부인 신분관계를 가지고 동서하던 중 피청구인을 포태하여 출산한 사실" -/
  f1 : w.conception = some .inMarriage
  /-- [s10] 원문: "동서하던 중 피청구인을 포태하여" -/
  f2 : w.living = some .together

theorem holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of w hf.f1 (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    conception := some .inMarriage
    living := some .together }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87므73-2 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s19] 원문: "이 사건 청구를 제소기간이 경과된 후의 친생부인의 소로 보아 이 사건 심판청구를 각하하였음은 정당하고"

**미증명** (no_facts): 청구인이 피청구인의 출생을 안 날과 소를 낸 날이 판결문에 없다. 법원은 제소기간이 경과되었다는 결론만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "친생부인의 소로 보아" -/
  f1 : w.suit = some .denial
  /-- [s10] 원문: "법률상 부부인 신분관계를 가지고 동서하던 중 피청구인을 포태하여 출산한 사실" -/
  f2 : w.plaintiff = some .husband

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial
    plaintiff := some .husband }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C87Meu73
