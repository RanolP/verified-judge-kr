import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2004-03-26 선고 2001두10790 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-26_2001두10790.md` (sha256 `64ce024c4f42d7f6…`).
문장 대장: `docs/nts15/ledger/2001두10790.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du10790

namespace I1

/-!
## 쟁점 2001두10790-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "소급과세금지의 원칙에 위배된다는 원고의 상고이유 주장은 받아들일 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고 법인의 1992 내지 1993 사업연도의 각 법인세" -/
  f1 : w.tax = some .corporate
  /-- [s12] 원문: "1992. 1. 1.부터는 개정된 제18조 제4항의 규정을 적용한다는 것" -/
  f2 : w.effectiveFrom = some 19920101
  /-- [s12] 원문: "1992 내지 1993 사업연도" -/
  f3 : ∀ c : Date, w.periodEnd = some c → 19920101 ≤ c

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  refine no_retro_of_order w (fun c e hc he => ?_)
  simp [completion, hf.f1, Tax.kind] at hc
  rw [hf.f2] at he
  cases he
  exact hf.f3 c hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    effectiveFrom := some 19920101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du10790
