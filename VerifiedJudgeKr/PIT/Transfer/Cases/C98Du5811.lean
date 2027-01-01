import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-06-13 선고 98두5811 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-06-13_98두5811.md` (sha256 `5fc93971944e21c3…`).
문장 대장: `docs/pit88/ledger/98두5811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du5811

namespace I1

/-!
## 쟁점 98두5811-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "이를 양도소득세 과세대상인 자산의 양도에 해당한다거나 자산의 양도로 인한 소득이 있었다고 할 수 없다고 판단한 것은 앞서 본 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: permit_void, void_contract
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "이 사건 토지를 매도한 뒤" -/
  f2 : w.form = some .sale
  /-- [s9] 원문: "토지거래허가를 받지 아니한 부분에 관한 원고 등과 위 소외 회사 사이의 매매계약" -/
  f3 : w.voidCause = some .noLandPermit
  /-- [s9] 원문: "위 토지거래허가를 받은 토지 부분에 관하여 소유권이전등기를 경료해 주었으나, 소외 조흥은행이 신청한 경매절차에서 이 사건 토지 전체가 1995. 12. 30. 소외 2에게 낙찰된 사실" -/
  f4 : w.registeredToBuyer = false

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h
  exact h.2.2.1 (Or.inr ⟨Or.inr ⟨_, hf.f3⟩, fun e => by simp [hf.f4] at e⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    voidCause := some .noLandPermit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du5811
