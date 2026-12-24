import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2010-05-27 선고 2007두26711 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두26711.md` (sha256 `7005f2ccb9ab79de…`).
문장 대장: `docs/gift48/ledger/2007두26711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2007Du26711

namespace I1

/-!
## 쟁점 2007두26711-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s14] 원문: "이 사건 증여세 등 부과처분이 위법"

이 판결이 스스로 세운 법리로 증명함: contributed_income_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "그 수입의 전부를 공익목적사업에 사용" -/
  f1 : w.contributedIncomeUsedPct = some 100

theorem holding (w : World) (hf : Findings w) : ¬ IncomeShortfall w := by
  exact not_incomeShortfall_of_all hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contributedIncomeUsedPct := some 100 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2007Du26711
