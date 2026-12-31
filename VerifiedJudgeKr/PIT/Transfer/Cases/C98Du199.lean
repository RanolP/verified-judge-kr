import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-10-27 선고 98두199 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-27_98두199.md` (sha256 `1d963315f711fd9c…`).
문장 대장: `docs/pit88/ledger/98두199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du199

namespace I1

/-!
## 쟁점 98두199-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "원심의 사실인정 및 판단은 앞서 본 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: settlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지의 2분의 1 지분" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "소송상 화해가 성립되었고" -/
  f2 : w.form = some .settlement
  /-- [s9] 원문: "이 사건 토지의 2분의 1 지분에 관하여 같은 날 약정을 원인으로 한 소유권이전등기절차를 이행하고 위 소외인은 나머지 청구를 포기하기로 하는 내용의 소송상 화해" -/
  f3 : w.mutualConcession = true

theorem holding (w : World) (hf : Findings w) : InScope w ∧ MutualSettlement w := by
  refine ⟨by simp [InScope, hf.f1], hf.f2, hf.f3, fun h1 h2 => ⟨by simp [InScope, hf.f1], ?_⟩⟩
  simp only [Onerous, hf.f2]
  exact ⟨h1, h2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .settlement
    mutualConcession := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du199
