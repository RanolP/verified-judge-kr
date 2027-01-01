import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2005-03-11 선고 2004두1261 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-03-11_2004두1261.md` (sha256 `dceec9b1ff1a41ef…`).
문장 대장: `docs/pit101/ledger/2004두1261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2004Du1261

namespace I1

/-!
## 쟁점 2004두1261-1 — 보정용

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s8] 원문: "원심의 위와 같은 인정 및 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: joint_business
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "소득세법 제41조 제1항" -/
  f1 : w.basis = .art41
  /-- [s7] 원문: "동생인 소외인" -/
  f2 : w.kin = some .sibling
  /-- [s7] 원문: "소외인과 공동으로 이 사건 토지와 건물을 일괄하여 임대하는 사업을 영위함에 있어 원고가 특수관계자인 소외인에게 이 사건 토지 중 1/2을 무상으로 사용하게 한 것" -/
  f3 : w.jointBusiness = true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inl hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art41
    kin := some .sibling
    jointBusiness := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2004Du1261
