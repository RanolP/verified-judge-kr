import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1991-11-26 선고 91도2344 (폭력행위등처벌에관한법률위반,공무집행방해,병역법위반)

원문: precedent-kr `형사/대법원/대법원_1991-11-26_91도2344.md` (sha256 `5014511182c3cedc…`).
문장 대장: `docs/mil88/ledger/91도2344.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C91Do2344

namespace I1

/-!
## 쟁점 91도2344-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s22] 원문: "입영하지 아니할 정당한 사유에 해당된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: inquiry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "그로부터 동대에 알아보고 처리하여 주겠다는 답변을 들은 것" -/
  f1 : w.reason = some .inquiry

theorem holding (w : World) (hf : Findings w) : NotCause w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl hf.f1)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .inquiry }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C91Do2344
