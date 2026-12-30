import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1991-03-27 선고 90도2858 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1991-03-27_90도2858.md` (sha256 `a2d5027c6ed048a3…`).
문장 대장: `docs/broker33/ledger/90도2858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C90Do2858

namespace I1

/-!
## 쟁점 90도2858-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s10] 원문: "원심의 이와 같은 판단은 정당한 것으로 수긍이 되고"

**미증명** (vocab_gap): 피고인이 매도인이나 매수인에게서 의뢰를 받지 않았다는 말이 판결문에 없다. 판결문이 말하는 것은 매도인의 대리인과 매수인이 각각 다른 중개업자에게 의뢰했고 거래가 그 중개로 이루어졌다는 것이다(s8). 법원은 "다른 중개업자의 중개로" 매수·매도했다는 이유로 직접 거래가 아니라고 했는데, 다른 중개업자를 거친 거래라는 사실을 옮길 어휘가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부동산중개업법 제15조 제5호" -/
  f1 : w.charge = some .selfDeal
  /-- [s8] 원문: "다른 중개업자의 중개로 이 사건 부동산을 매수매도한 피고인" -/
  f2 : w.dealRole = some .principal

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .selfDeal
    dealRole := some .principal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C90Do2858
