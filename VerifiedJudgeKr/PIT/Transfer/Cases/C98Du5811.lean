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
[s9] 원문: "법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: void_contract
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "이 사건 토지를 매도한 뒤" -/
  f2 : w.form = some .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "확정적으로 무효가 되었다고 할 것" -/
  a1 : w.void = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ TransferPre2011 w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    void := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du5811
