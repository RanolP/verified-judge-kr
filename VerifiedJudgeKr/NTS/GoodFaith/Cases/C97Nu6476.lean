import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1998-12-23 선고 97누6476 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-23_97누6476.md` (sha256 `6cb898e3e3399e15…`).
문장 대장: `docs/nts15/ledger/97누6476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C97Nu6476

namespace I1

/-!
## 쟁점 97누6476-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s9] 원문: "위반된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: not_retroactive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "법인세" -/
  f1 : w.taxKind = some .period
  /-- [s14] 원문: "1992. 내지 1994. 각 사업연도" -/
  f2 : ∀ c : Date, w.periodEnd = some c → 19920101 ≤ c
  /-- [s9] 원문: "1991. 1. 1. 이후 최초로 개시하는 사업연도분부터 적용되는" -/
  f3 : w.effectiveFrom = some 19910101

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  refine no_retro_of_order w (fun c e hc he => ?_)
  simp [completion, hf.f1] at hc
  rw [hf.f3] at he
  cases he
  exact Nat.le_trans (by decide) (hf.f2 c hc)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxKind := some .period
    effectiveFrom := some 19910101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C97Nu6476
