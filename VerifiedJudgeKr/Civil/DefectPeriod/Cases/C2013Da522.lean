import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2015-06-24 선고 2013다522 (구상금등(하자담보책임 및 불완전이행 사건))

원문: precedent-kr `민사/대법원/대법원_2015-06-24_2013다522.md` (sha256 `13ace3c3da2e59a7…`).
문장 대장: `docs/sale573/ledger/2013다522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2013Da522

namespace I1

/-!
## 쟁점 2013다522-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s11] 원문: "불완전이행으로 인한 손해배상책임을 인정한 원심의 위와 같은 판단은 정당하고, 거기에 상법 제69조의 적용 범위에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: breach_outside69
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "불완전이행으로 인한 손해배상책임" -/
  f1 : w.basis = some .breach

theorem holding (w : World) (hf : Findings w) : ¬ Cut w := by
  exact not_cut_of_basis w (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .breach }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2013Da522
