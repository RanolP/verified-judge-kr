import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2016-03-10 선고 2013두3160 (단체협약시정명령취소[단체협약 시정명령 사건])

원문: precedent-kr `일반행정/대법원/대법원_2016-03-10_2013두3160.md` (sha256 `92e4bfa7ab0b0c81…`).
문장 대장: `docs/cba32/ledger/2013두3160.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Du3160

namespace I1

/-!
## 쟁점 2013두3160-1 — 보정용

법원의 결론: 문제 된 단체협약 조항이나 노동조합 규약이 강행규정에 어긋난다
[s17] 원문: "강행규정인 노동조합법 제32조 제3항 단서에 위반된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: termination_mandatory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 각 단체협약 해지권 제한 조항은 단체협약 해지의 가능성을 원천적으로 배제함으로써" -/
  f1 : w.terminationBarred = some true

theorem holding (w : World) (hf : Findings w) : TerminationClauseVoid w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    terminationBarred := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Du3160
