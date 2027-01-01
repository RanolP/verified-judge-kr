import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1997-10-10 선고 96누6387 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-10_96누6387.md` (sha256 `923cb2ac25de971a…`).
문장 대장: `docs/pit88/ledger/96누6387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu6387

namespace I1

/-!
## 쟁점 96누6387-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "원심의 위와 같은 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: truster_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지의 2/3 지분" -/
  f1 : w.asset = some .realEstate
  /-- [s10] 원문: "이 사건 토지의 2/3 지분을 모두 양도하고" -/
  f2 : w.form = some .sale
  /-- [s10] 원문: "소외 1에게 등기명의를 신탁하였다가 1992. 11. 30. 이 사건 토지의 2/3 지분을 모두 양도하고" -/
  f3 : w.disposer = .truster

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ TrustDefeats w := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [TrustDefeats, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    disposer := .truster }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu6387
