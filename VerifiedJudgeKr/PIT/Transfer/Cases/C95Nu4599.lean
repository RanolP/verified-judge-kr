import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1995-11-24 선고 95누4599 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-24_95누4599.md` (sha256 `c88f87e16b167680…`).
문장 대장: `docs/pit88/ledger/95누4599.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C95Nu4599

namespace I1

/-!
## 쟁점 95누4599-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s31] 원문: "상고를 기각"

**미증명** (rule_gap): 다툼은 원고(아내)가 남편에게서 받은 주택을 판 것이 1세대1주택 비과세인지였다(s16~s22). 규칙에 비과세가 없다. 남편→아내의 위자료 이전이 양도라는 전제 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "자신의 소유인 주택의 소유권을 이전" -/
  f1 : w.asset = some .realEstate
  /-- [s15] 원문: "남편이 아내에 대한 위자료를 지급하기 위한 방법으로" -/
  f2 : w.form = some .alimony

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w ∧ Onerous w := by
  simp [InScope, Onerous, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .alimony }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C95Nu4599
