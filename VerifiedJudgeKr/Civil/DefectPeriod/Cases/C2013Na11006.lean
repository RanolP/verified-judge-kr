import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 전주지방법원 2014-10-02 선고 2013나11006 (손해배상(기))

원문: precedent-kr `민사/하급심/전주지방법원_2014-10-02_2013나11006.md` (sha256 `d6f9338f9295881f…`).
문장 대장: `docs/sale573/ledger/2013나11006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2013Na11006

namespace I1

/-!
## 쟁점 2013나11006-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s60] 원문: "감리계약의 법적 성격을 도급계약으로 보는 것을 전제로 한 피고의 이 부분 주장은 이유 없다"

이 판결이 스스로 세운 법리로 증명함: supervision_not_work
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "건축사인 피고와 사이에, 위와 같은 내용의 건물의 신축 및 증축공사에 대한 설계 및 감리계약을 체결하였다" -/
  f1 : w.basis = some .supervision

theorem holding (w : World) (hf : Findings w) : ¬ Lapsed w := by
  exact not_lapsed_of_noPeriod w (Or.inr (Or.inr hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .supervision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2013Na11006
