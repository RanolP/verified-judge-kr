import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2001-05-29 선고 2001도1570 (공문서위조·무고·변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2001-05-29_2001도1570.md` (sha256 `3ed5729e1dfd6379…`).
문장 대장: `docs/confisc48/ledger/2001도1570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2001Do1570

namespace I1

/-!
## 쟁점 2001도1570-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s12] 원문: "원심은 피고인으로부터 위 600만 원을 추징하였으니, 원심판결에는 구 변호사법 제94조 소정의 추징에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: loan_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 변호사법 제94조 소정의 추징" -/
  f1 : w.basis = .attorney116
  /-- [s11] 원문: "이자 및 반환에 관한 약정 없이 차용금 명목으로 1,000만 원을 교부받아 그 중 피고인이 600만 원을" -/
  f2 : w.asset = some .loanPrincipal

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  apply not_collectible_of_object
  simp [ObjectOk, NotPrincipal, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    asset := some .loanPrincipal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2001Do1570
