import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-05-14 선고 2000두5180 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-14_2000두5180.md` (sha256 `d4dcdeb4881b7921…`).
문장 대장: `docs/inh60/ledger/2000두5180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du5180

namespace I1

/-!
## 쟁점 2000두5180-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "같은 취지의 원심판결은 정당하고, 거기에 원고들이 상고이유로 주장하는 바와 같은 비상장주식의 평가에 관한 법리오해, 판례위반 등의 위법이 있다고 할 수 없다"

**미증명** (rule_gap): 쟁점은 비상장주식의 보충적 평가(순자산가액)에서 자산 평가차익에 대한 장래의 법인세 등을 부채로 공제할 수 있는지다. 규칙은 구 상속세법 시행령 제5조 제6항의 산식을 옮기지 않았고 w.suppApplied(보충적 평가방법 전체를 법령대로 적용했다)로만 받는데, 법원이 판단한 것은 다투어진 부채 공제 하나뿐이어서 w.suppApplied로 옮기면 구절보다 더 말하게 된다. 또 시가를 산정하기 어렵다는 것(HardToAssess w), 과세관청이 보충적 평가방법을 썼다는 것, 재산이 비상장주식이라는 것을 이 사건의 사실로 말하는 구절이 없다(s8은 법령 해석, s10의 '비상장주식의 평가'는 상고이유의 표시다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 상속개시 당시로서는" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du5180
