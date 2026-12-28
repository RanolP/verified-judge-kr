import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2000-05-12 선고 2000다4272 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2000-05-12_2000다4272.md` (sha256 `15316abed8a6253e…`).
문장 대장: `docs/mort360/ledger/2000다4272.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2000Da4272

namespace I1

/-!
## 쟁점 2000다4272-1 — 보정용

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s9] 원문: "원고는 위 배당절차에서 우선변제를 받을 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: subro_deadline
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "배당요구의 종기가 지난 1998. 11. 27.에야 비로소 물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f1 : w.orderedOn = some 19981127
  /-- [s9] 원문: "이 사건 배당요구의 종기 즉, 제3채무자인 대한민국이 공탁의 사유신고를 한 1998. 10. 19." -/
  f2 : w.demandDeadline = some 19981019
  /-- [s9] 원문: "물상대위에 기한 채권압류 및 전부명령을 받고" -/
  f3 : w.exercise = some .attachment

theorem holding (w : World) (hf : Findings w) : SubrogationLost w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f3, 19981127, 19981019, hf.f1, hf.f2, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    orderedOn := some 19981127
    demandDeadline := some 19981019
    exercise := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2000Da4272
