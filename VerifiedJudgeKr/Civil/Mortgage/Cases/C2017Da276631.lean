import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2022-03-31 선고 2017다276631 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2022-03-31_2017다276631.md` (sha256 `bb621a2d22672151…`).
문장 대장: `docs/mort360/ledger/2017다276631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2017Da276631

namespace I1

/-!
## 쟁점 2017다276631-1 — 검증용(사후 검증)

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s19] 원문: "이 사건 배당절차에서 우선변제를 받을 수 없다"

이 판결이 스스로 세운 법리로 증명함: subro_deadline
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고는 2016. 10. 26. 이 사건 배당절차에서" -/
  f1 : w.exercisedOn = some 20161026
  /-- [s17] 원문: "2016. 6. 16. 공탁사유를 신고하였고" -/
  f2 : w.demandDeadline = some 20160616

theorem holding (w : World) (hf : Findings w) : SubrogationLost w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨_, _, hf.f1, hf.f2, by decide⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exercisedOn := some 20161026,
    demandDeadline := some 20160616 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2017Da276631
