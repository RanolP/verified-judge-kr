import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2023-01-12 선고 2020도2154 (국민체육진흥법위반)

원문: precedent-kr `형사/대법원/대법원_2023-01-12_2020도2154.md` (sha256 `c187a3a2d5bb634e…`).
문장 대장: `docs/confisc48/ledger/2020도2154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2020Do2154

namespace I1

/-!
## 쟁점 2020도2154-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s20] 원문: "형법 제48조 제1항 제2호, 제2항이 규정한 추징의 대상에 해당하지 아니한다"

이 판결이 스스로 세운 법리로 증명함: account_not_thing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "형법 제48조 제1항 제2호, 제2항에 기하여 피고인으로부터 129,850,610원의 추징을 명한" -/
  f1 : w.basis = .code48
  /-- [s18] 원문: "129,850,610원을 피고인 명의 은행 계좌로 송금 받은 사실" -/
  f2 : w.asset = some .account

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  exact not_collectible_of_object w (not_object48_of_asset w hf.f1 hf.f2 (by decide) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .account }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2020Do2154
