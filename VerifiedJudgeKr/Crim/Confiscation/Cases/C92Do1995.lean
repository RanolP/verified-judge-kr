import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1992-12-08 선고 92도1995 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1992-12-08_92도1995.md` (sha256 `adae00a6901c7503…`).
문장 대장: `docs/confisc48/ledger/92도1995.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C92Do1995

namespace I1

/-!
## 쟁점 92도1995-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s27] 원문: "그 가액인 금 10,000,000원을 피고인으로부터 추징한 제1심판결을 유지한 원심의 조처는 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 부도난 뇌물 수표를 돌려주고 그 대신 받은 현금·자기앞수표도 몰수·추징의 대상인지가 다툼이다. "부도된 수표에 대체하여 교부된" 것이라는 사실은 Link의 어휘에 없고, 이를 뇌물로 받은 것(bribeTaken)으로 옮기면 "피고인이 수수한 뇌물로서"(s27)라는 결론을 받는 것이어서 순환이다. 그래서 ObjectOk를 증명하지 못한다. 나머지 추징 요건의 사실은 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s26] 원문: "현금 300,000원 등 액면 합계 금 10,000,000원을 피고인에게 교부하고" -/
  f2 : w.asset = some .tangible
  /-- [s26] 원문: "피고인이 이를 수수하였다는 것이고" -/
  f3 : w.side = some .taker
  /-- [s26] 원문: "피고인이 이를 수수하였다는 것이고" -/
  f4 : w.flow = some .toDefendant
  /-- [s13] 원문: "피고인이 뇌물을 수수한다는 의사로 위의 수표를 교부받은 것일 뿐 장차 반환할 의사로 교부받은 것이 아니라고 인정하였고, 이와 같은 원심의 사실인정은 정당한 것으로 보이므로" -/
  f5 : w.crimeFact = some .convicted
  /-- [s27] 원문: "이미 소비하여" -/
  f6 : w.state = some .gone
  /-- [s26] 원문: "액면 합계 금 10,000,000원" -/
  f7 : w.quantifiable = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    side := some .taker
    flow := some .toDefendant
    crimeFact := some .convicted
    state := some .gone
    quantifiable := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C92Do1995
