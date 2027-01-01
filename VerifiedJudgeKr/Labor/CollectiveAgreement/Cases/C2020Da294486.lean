import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2022-03-31 선고 2020다294486 (임금)

원문: precedent-kr `민사/대법원/대법원_2022-03-31_2020다294486.md` (sha256 `7a9b905cd68fb9da…`).
문장 대장: `docs/cba32/ledger/2020다294486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2020Da294486

namespace I1

/-!
## 쟁점 2020다294486-1 — 검증용(사후 검증)

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s22] 원문: "2급 이상 근로자인 원고들에 대하여 이 사건 노사합의의 효력이 미치지 않는다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: same_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "단체협약에 의하면, 2급 이상인 근로자는 노동조합에 가입할 수 없다" -/
  f1 : w.excluded = some (.gradeUp 2)
  /-- [s14] 원문: "원고 2 내지 원고 24, 원고 112, 원고 113은 인사노무직 또는 2급 이상(이하 ‘2급 이상’이라 한다)의 근로자" -/
  f2 : w.workers = some [.gradeUp 2]

theorem holding (w : World) (hf : Findings w) : NotBound w := by
  exact Or.inl (Or.inr ⟨_, _, hf.f1, hf.f2, by simp, by simp⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    excluded := some (.gradeUp 2)
    workers := some [.gradeUp 2] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2020Da294486
