import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1990-12-11 선고 90므637 (친생부인)

원문: precedent-kr `가사/대법원/대법원_1990-12-11_90므637.md` (sha256 `6f699519f7ce912e…`).
문장 대장: `docs/parent847/ledger/90므637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C90Meu637

namespace I1

/-!
## 쟁점 90므637-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s17] 원문: "친생부인의 소의 방법에 의하지 아니하고 친생자관계의 부존재확인을 구할 수는 없는 것이다"

**미증명** (no_facts): 추정의 요건을 갖추었다는 것까지는 서지만(부분 증명), 소가 허용되지 않는다는 결론에는 추정을 깨뜨린 확정판결·확정심판이 없고 허가로 풀리지도 않았다는 사실이 있어야 한다. 판결문에 그런 재판·허가가 없다는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "혼인중에 포태하였음이 명백한 피청구인" -/
  f1 : w.conception = some .inMarriage
  /-- [s15] 원문: "1년에 한번 정도로 찾아와 만났다" -/
  f2 : w.living = some .apartMeeting

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of w hf.f1 (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    conception := some .inMarriage
    living := some .apartMeeting }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90므637-2 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s21] 원문: "그 기간을 넘어 제기된 이 사건 친생부인의 청구가 부적법하다고 한 원심의 판단은 정당하며"

**미증명** (no_facts): 피청구인의 출생일, 청구인이 출생을 안 날, 소를 낸 날이 판결문에 없다. 법원은 1년의 기간을 넘었다는 결론만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 친생부인의 청구" -/
  f1 : w.suit = some .denial
  /-- [s13] 원문: "김수옥이 혼인한 후 청구인은 다른 여자와 부첩관계를 맺고" -/
  f2 : w.plaintiff = some .husband
  /-- [s21] 원문: "친생부인의 소는 자식의 출생을 안 날로부터 1년 내에 제기되어야 하도록 규정되어 있으므로" -/
  f3 : w.old847Applied = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .denial
    plaintiff := some .husband
    old847Applied := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C90Meu637
