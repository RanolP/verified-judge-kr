import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1992-07-24 선고 91므566 (인지및부양료)

원문: precedent-kr `가사/대법원/대법원_1992-07-24_91므566.md` (sha256 `ca52cf468a3b1739…`).
문장 대장: `docs/parent847/ledger/91므566.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C91Meu566

namespace I1

/-!
## 쟁점 91므566-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s34] 원문: "이 사건 인지청구는 위 친생추정과 서로 모순된다고 할 수 없게 된 것이다."

**미증명** (rule_conflict): 옮긴 사실에 규칙을 적용하면 추정이 미치고 친생부인 판결이 없어 WrongAction(부적법)이 나온다. 대법원은 친생자관계부존재확인 심판이 잘못 받아들여졌더라도 확정된 이상 그 기판력이 제3자에게 미쳐 친생추정의 효력이 사라진다고 보아 인지청구를 허용했다(s27-s34). 규칙의 PresumptionOff와 WrongAction에는 확정된 부존재확인 심판으로 추정이 사라지는 예외가 없고, World에도 그 심판의 확정을 담을 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 인지청구" -/
  f1 : w.suit = some .recognition
  /-- [s35] 원문: "청구인들이 과연 피청구인의 친생자인지 여부" -/
  f2 : w.plaintiff = some .child
  /-- [s35] 원문: "청구인들이 과연 피청구인의 친생자인지 여부" -/
  f3 : w.defendant = some .livingParty
  /-- [s8] 원문: "1이 1972.4.24. 청구외" -/
  f4 : w.marriedOn = some 19720424
  /-- [s9] 원문: "그 혼인중에 동거하면서 청구인들을 각 포태하여" -/
  f5 : w.conception = some .inMarriage
  /-- [s9] 원문: "그 혼인중에 동거하면서 청구인들을 각 포태하여" -/
  f6 : w.living = some .together
  /-- [s21] 원문: "친생부인의 심판을 따로 받지 않은 상태에서 제기된 청구인들의 이 사건 인지청구" -/
  f7 : w.denialFinal = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    plaintiff := some .child
    defendant := some .livingParty
    marriedOn := some 19720424
    conception := some .inMarriage
    living := some .together
    denialFinal := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C91Meu566
