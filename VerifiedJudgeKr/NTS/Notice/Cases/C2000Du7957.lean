import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2001-06-12 선고 2000두7957 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-12_2000두7957.md` (sha256 `7c0f2010ca1d6b38…`).
문장 대장: `docs/ntc9/ledger/2000두7957.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2000Du7957

namespace I1

/-!
## 쟁점 2000두7957-1 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s8] 원문: "납세고지서에 세율을 기재하지 아니하였으므로 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: omission_unlawful
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 양도소득세부과처분" -/
  f1 : w.tax = some .income
  /-- [s8] 원문: "그 납세고지서에 세율을 기재하지 아니하였으므로" -/
  f2 : .rate ∈ w.missing

theorem holding (w : World) (hf : Findings w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.rate, .incomeBase .rate hf.f1 (Or.inr rfl), Or.inl hf.f2, h .rate⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    missing := [.rate] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2000Du7957
