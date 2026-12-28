import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1974-11-12 선고 74도2920 (부정수표단속법위반·사기)

원문: precedent-kr `형사/대법원/대법원_1974-11-12_74도2920.md` (sha256 `6405b72e33a03ae3…`).
문장 대장: `docs/badcheck2/ledger/74도2920.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C74Do2920

namespace I1

/-!
## 쟁점 74도2920-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s7] 원문: "피고인이 위 미국항공 제1은행을 지급인으로 하는 당좌수표를 발행한 사실에 대하여 부정수표단속법 제2조 제1항이 적용될 수는 없다고 판단하고 있는바, 원심의 위와 같은 판단은 정당하다"

**미증명** (vocab_gap): 지급인이 국내에 지점이나 대리점으로 있지 않은 외국은행이라는 사정을 적을 필드가 없다. 제2조의 금융기관이 국내법의 적용을 받는 곳에 한한다는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부정수표단속법 제2조 제1항이 적용될 수는 없다" -/
  f1 : w.charge = .illegal
  /-- [s7] 원문: "당좌수표를 발행한 사실" -/
  f2 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C74Do2920
