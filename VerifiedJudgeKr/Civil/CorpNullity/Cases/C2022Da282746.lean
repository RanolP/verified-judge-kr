import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2025-02-20 선고 2022다282746 (신주발행무효의소[주주명부상 주주가 자신을 배제시킨 채로 신주발행 절차가 진행되었다고 주장하면서 회사를 상대로 신주발행무효의 소를 제기한 사건])

원문: precedent-kr `민사/대법원/대법원_2025-02-20_2022다282746.md` (sha256 `56e487f7b20a5bb1…`).
문장 대장: `docs/corpnull429/ledger/2022다282746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2022Da282746

namespace I1

/-!
## 쟁점 2022다282746-1 — 보정용

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s28] 원문: "피고로서는 실질주주명부상 주주로 기재된 원고에게 신주인수권을 행사하게 하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "원고는 이 사건 신주발행 무렵 피고의 실질주주명부에 10만 주를 보유한 주주로 기재되어 있었고" -/
  f1 : w.onRegister = some true

theorem holding (w : World) (hf : Findings w) : MayExercise w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다282746-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s35] 원문: "이 사건 신주발행을 무효로 할 정도로 중대한 하자가 있는지에 관하여 추가로 심리를 할 필요가 있음을 지적하여 둔다"

**미증명** (court_undetermined): 대법원은 주주배정과 제3자배정 가운데 어디에 해당하는지, 요건과 절차를 갖추었는지, 무효로 할 정도의 흠인지를 더 심리하라고 파기환송했다. 실질주주명부상 주주 대부분을 배제한 것으로 "보인다"는 말(s32)은 확정된 인정이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "426만 주를 발행하였다" -/
  f1 : w.act = some .shares
  /-- [s18] 원문: "피고는 2020. 3. 7." -/
  f2 : w.actOn = some 20200307
  /-- [s25] 원문: "원고는 이 사건 신주발행 무렵 피고의 실질주주명부에 10만 주를 보유한 주주로 기재되어 있었고" -/
  f3 : w.onRegister = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20200307
    onRegister := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2022Da282746
