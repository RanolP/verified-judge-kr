import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-01-21 선고 98두20018 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-21_98두20018.md` (sha256 `4e628fa65f5a8866…`).
문장 대장: `docs/pit88/ledger/98두20018.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du20018

namespace I1

/-!
## 쟁점 98두20018-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s12] 원문: "이러한 원심의 조치는 앞서 본 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: burdened_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1993. 8. 30." -/
  f1 : w.date = some 19930830
  /-- [s12] 원문: "이 사건 부동산" -/
  f2 : w.asset = some .realEstate
  /-- [s12] 원문: "병원 경영에 제공된 9,799,491,948원 상당의 각종 자산 및 병원 경영과 관련하여 생긴 3,448,694,516원 상당의 채무를 이 의료법인에 출연하여" -/
  f3 : w.form = some .burdenedGift
  /-- [s12] 원문: "3,448,694,516원 상당의 채무를 이 의료법인에 출연하여" -/
  f4 : w.debtAssumed = true
  /-- [s12] 원문: "의료법인 △△의료재단을 설립하고" -/
  f5 : w.recipient = some .corporation

theorem holding (w : World) (hf : Findings w) : w.evidentNonPayment = false → TransferMet w := by
  intro h; exact ⟨by simp [InScope, hf.f2], by simp [Onerous, BurdenedDebtPart, h, hf.f1, hf.f3, hf.f4, hf.f5]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19930830
    asset := some .realEstate
    form := some .burdenedGift
    debtAssumed := true
    recipient := some .corporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du20018
