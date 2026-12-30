import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1970-07-21 선고 70므18 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1970-07-21_70므18.md` (sha256 `3f14b588c50c4046…`).
문장 대장: `docs/parent847/ledger/70므18.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C70Meu18

namespace I1

/-!
## 쟁점 70므18-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s12] 원문: "그 혼인은 취소를 면치 못할 것이었다고 단정하였음이 뚜렷하고 기록상 그 판시내용에 어떠한 위법이 있었음을 인정할만한 사유는 발견되지 않는바"

**미증명** (no_facts): 이 소가 혼인취소의 소라는 것을 말하는 청구나 상고이유 구절이 없다. 당사자 표시와 이유 어디에도 청구 내용이 없고, 혼인의 취소는 결론 문장(s12 "그 혼인은 취소를 면치 못할 것이었다")과 참조조문·사건명에만 나온다. 중혼이 성립한다는 것까지는 다툰 사유(s13)와 이혼무효 확정심판의 사실(s11)에서 나온다(부분 증명).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "전시 혼인을 중혼이었다고 단정하였음이 위법이었다고 논란하는 것" -/
  f2 : w.ground = some .bigamy
  /-- [s11] 원문: "1957.5.5 청구인과 혼인하였다가 청구인이 알지 못하는 사이에 1961.4.1자로 그 판시와 같은 방법에 의하여 작성된 협의이혼신고서를 제출한 후 1963.3.1 당시 내연관계에 있었던 피청구인과의 혼인신고를 하고 1965.12.13 사망하게 되었던 것인바, 동인이 사망한 후 청구인이 검사를 상대로 위 협의이혼의 무효확인을 구하는 소를 제기하여 그 판시와 같은 확정심판을 받았고" -/
  f3 : w.priorMarriageSubsisting = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : GroundMet w := by
  exact Or.inl ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .bigamy
    priorMarriageSubsisting := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C70Meu18
