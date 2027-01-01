import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-11-09 선고 2000두8608 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_2000두8608.md` (sha256 `5e81a16bbd4a32ff…`).
문장 대장: `docs/nts15/ledger/2000두8608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du8608

namespace I1

/-!
## 쟁점 2000두8608-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s18] 원문: "소급과세금지 내지 조세법률주의에 관한 헌법규정에 위반된다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: period_end_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고의 1993년 및 1994년 귀속 종합소득세 과세표준 및 세액을 경정한" -/
  f1 : w.tax = some .income
  /-- [s17] 원문: "원고의 1993년 및 1994년 귀속 종합소득세 과세표준 및 세액을 경정한" -/
  f2 : ∀ c : Date, w.periodEnd = some c → 19931231 ≤ c
  /-- [s18] 원문: "1993. 12. 31. 이후 최초로 종료하는 과세기간분부터 적용하도록 규정한 위 대통령령 부칙 제1조 단서 및 제4조" -/
  f3 : w.effectiveFrom = some 19931231

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  refine no_retro_of_order w (fun c e hc he => ?_)
  simp [completion, hf.f1, Tax.kind] at hc
  rw [hf.f3] at he
  cases he
  exact hf.f2 c hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    periodEnd := some 19931231
    effectiveFrom := some 19931231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2000Du8608
