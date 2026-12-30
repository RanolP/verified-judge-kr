import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2000-02-11 선고 99도2983 (부정수표단속법위반·유가증권위조·위조유가증권행사(예비적죄명:업무상배임)·사기)

원문: precedent-kr `형사/대법원/대법원_2000-02-11_99도2983.md` (sha256 `92ded939d21026f9…`).
문장 대장: `docs/jeop326/ledger/99도2983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C99Do2983

namespace I1

/-!
## 쟁점 99도2983-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s12] 원문: "위 특별사면 이전에 저지른 것으로 공소제기된 부정수표단속법위반의 점에 대한 주위적 공소사실은 면소판결의 대상에 해당하지 아니한다"

이 판결이 스스로 세운 법리로 증명함: general_amnesty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "형의 언도의 효력을 상실케 하는 특별사면을 받았음을 알 수 있으므로" -/
  f1 : w.amnesty = some .special

theorem holding (w : World) (hf : Findings w) : ¬ AmnestyBar w := by
  simp [AmnestyBar, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amnesty := some .special }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C99Do2983
