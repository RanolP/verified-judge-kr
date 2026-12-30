import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1984-03-27 선고 84므9 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1984-03-27_84므9.md` (sha256 `2ace7814c5e40163…`).
문장 대장: `docs/parent847/ledger/84므9.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C84Meu9

namespace I1

/-!
## 쟁점 84므9-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s16] 원문: "중혼의 금지규정에 위반한 것이 되어 혼인의 취소사유에 해당된다 할 것이다"

**미증명** (no_facts): 이 소가 혼인취소의 소이고 내세운 사유가 중혼이라는 것을 말하는 청구나 상고이유 구절이 없다. 판결문은 상고이유의 내용을 적지 않았고(s8, s18), 중혼과 취소는 결론 문장(s16)과 참조조문·사건명에만 나온다. 협의이혼이 취소되어 전혼이 이어진 것으로 되었다는 사실(s12)만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이혼취소 심판청구를 하여 1982.4.8 청구인 승소의 심판을 받고 대구고등법원과 대법원을 거쳐 1982.12.14 확정되었는데" -/
  f3 : w.priorMarriageSubsisting = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorMarriageSubsisting := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C84Meu9
