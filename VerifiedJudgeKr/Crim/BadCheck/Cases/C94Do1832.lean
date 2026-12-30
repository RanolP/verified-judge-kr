import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-10-11 선고 94도1832 (부정수표단속법위반·자격모용유가증권작성·동행사)

원문: precedent-kr `형사/대법원/대법원_1994-10-11_94도1832.md` (sha256 `1d9ee7b978451826…`).
문장 대장: `docs/badcheck2/ledger/94도1832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do1832

namespace I1

/-!
## 쟁점 94도1832-1 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s18] 원문: "제1심판결 선고 이전에 이 사건 부도수표의 일부를 회수하였다거나 소지인의 처벌불원 의사표시가 있었음을 전제로 원심판결을 탓하는 소론은받아들일 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: bar_before_first_judgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 부도수표는 모두 제1심판결 선고 이후에 비로소 회수되었음을 엿볼 수 있을 뿐이다" -/
  f1 : w.recoveryTiming = some .afterFirstJudgment
  /-- [s16] 원문: "제1심판결 선고 이전에 부도수표의 일부라도 회수하였다거나 수표소지인이 피고인의 처벌을 원하지 아니하는 의사를 표시하였음을 인정할 만한 자료를 찾아볼 수 없고" -/
  f2 : w.wisher = some .nobody ∨ w.wishTiming = some .afterFirstJudgment

theorem holding (w : World) (hf : Findings w) : ¬ Barred w := by
  refine not_barred_of_late w (Or.inl hf.f1) ?_
  exact hf.f2.elim (fun h => Or.inr (by simp [HolderWish, h])) Or.inl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recovery := some .byDrawer
    recoveryTiming := some .afterFirstJudgment
    wisher := some .nobody }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do1832
