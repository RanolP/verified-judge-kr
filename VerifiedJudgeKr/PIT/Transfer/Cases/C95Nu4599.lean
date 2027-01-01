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
[s22] 원문: "비과세소득에 해당하지 아니한다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: own_exemption
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 주택을" -/
  f1 : w.asset = some .realEstate
  /-- [s22] 원문: "1992. 1. 24. 소외 이종호에게 이를 양도하였으므로" -/
  f2 : w.form = some .sale
  /-- [s15] 원문: "남편이 아내에 대한 위자료를 지급하기 위한 방법으로 자신의 소유인 주택의 소유권을 이전하는 것" -/
  f3 : w.gotAsAlimony = true
  /-- [s21] 원문: "원고가 1991. 3. 11. 이 사건 주택을 그의 남편인" -/
  f4 : w.acquiredOn = some 19910311
  /-- [s22] 원문: "1992. 1. 24. 소외 이종호에게 이를 양도" -/
  f5 : w.resoldOn = some 19920124

theorem holding (w : World) (hf : Findings w) : w.hardshipMove = false → TransferMet w ∧ ResaleNotExempt w := by
  intro h
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, hf.f3, h, _, _, hf.f4, hf.f5, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    gotAsAlimony := true
    acquiredOn := some 19910311
    resoldOn := some 19920124 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C95Nu4599
