import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2011-07-21 선고 2010두23644 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-21_2010두23644.md` (sha256 `fb3f52fe4bf4a89f…`).
문장 대장: `docs/pit88/ledger/2010두23644.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2010Du23644

namespace I1

/-!
## 쟁점 2010두23644-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s19] 원문: "처분은 이러한 범위 안에서 적법하다"

**미증명** (no_facts): 원고가 받은 대금을 반환하지 않고 보유한다는 것을 법원이 "보유하고 있다면"이라는 가정형(s18)으로만 말했다. 가정형을 사실로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 각 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s15] 원문: "각 전매계약" -/
  f2 : w.form = some .sale
  /-- [s15] 원문: "최종매수인들 명의로 각 소유권이전등기를 마쳐 주었다" -/
  f4 : w.registeredToBuyer = true
  /-- [s15] 원문: "최종매수인들과 위 망인을 직접 당사자로 하는 토지거래허가를 받아" -/
  f5 : w.voidCause = some .permitForOtherContract

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "토지거래허가를 배제하거나 잠탈하는 내용의 계약" -/
  a1 : w.permitEvasion

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.priceKept = true → TransferMet w ∧ ¬ VoidDefeats w := by
  intro h; exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [VoidDefeats, hf.f5, ha.a1, hf.f4, h]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    voidCause := some .permitForOtherContract
    registeredToBuyer := true
    permitEvasion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2010Du23644
