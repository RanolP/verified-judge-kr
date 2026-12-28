import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-02-03 선고 94도3122 (부정수표단속법위반·사문서위조·업무상배임·특정경제범죄가중처벌등에관한법률위반(업무상배임))

원문: precedent-kr `형사/대법원/대법원_1995-02-03_94도3122.md` (sha256 `277117adfce055c2…`).
문장 대장: `docs/badcheck2/ledger/94도3122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do3122

namespace I1

/-!
## 쟁점 94도3122-1 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s15] 원문: "같은법 제2조 제4항은 그 적용이 없다 할 것인바"

이 판결이 스스로 세운 법리로 증명함: bar_before_first_judgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "제1심판결이 선고된 이후 원심에 이르러서야 회수된 부도수표" -/
  f1 : w.recoveryTiming = some .afterFirstJudgment
  /-- [s15] 원문: "제1심판결이 선고된 이후 원심에 이르러서야 회수된 부도수표와 소지인이 처벌을 바라지 아니한다는 취지의 진정서가 제출된" -/
  f2 : w.wishTiming = some .afterFirstJudgment

theorem holding (w : World) (hf : Findings w) : ¬ Barred w := by
  exact not_barred_of_late w (Or.inl hf.f1) (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recoveryTiming := some .afterFirstJudgment
    wishTiming := some .afterFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do3122
