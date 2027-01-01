import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1990-11-13 선고 90누3713 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누3713.md` (sha256 `9df83f54e0848765…`).
문장 대장: `docs/pit88/ledger/90누3713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C90Nu3713

namespace I1

/-!
## 쟁점 90누3713-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s8] 원문: "이와 같은 취지의 원심판단은 정당"

이 판결이 스스로 세운 법리로 증명함: future_buyback, public_purchase
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s8] 원문: "공공용지의취득및보상에관한특례법에 정한 절차에 따라 소외 산업기지개발공사(이하 공사라 한다)와 손실보상에 관한 협의를 거쳐 이 사건 토지에 관하여 손실보상금을 받고 공사명의의 소유권이전등기를 하여 주었다는 것" -/
  f2 : w.form = some .expropriation
  /-- [s8] 원문: "공사는 사업완료후 분양가능지역(공공시설지역 제외)을 원토지소유자에게 분양하며 분양가격은 당초 매수가격으로 하기로 약정" -/
  f3 : w.undo = .futureBuybackOption

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ Undone w := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [Undone, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .expropriation
    undo := .futureBuybackOption }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C90Nu3713
