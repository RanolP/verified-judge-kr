import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2009-03-26 선고 2007도7725 (부패방지법위반·직무유기)

원문: precedent-kr `형사/대법원/대법원_2009-03-26_2007도7725.md` (sha256 `4dd3fc349712ed85…`).
문장 대장: `docs/confisc48/ledger/2007도7725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do7725

namespace I1

/-!
## 쟁점 2007도7725-1 — 검증용(사후 검증)

법원의 결론: 명한 추징이 옳다(요건과 금액)
[s39] 원문: "토지 매수대금 등을 공제하지 아니한 제1심판결을 그대로 유지한 조치는 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 근거 조항이 구 부패방지법 제50조 제3항이고(s30, s34) Basis에 없다. 토지의 시가와 추징액, 매수대금의 액수도 판결문에 없다. 처 명의로 산 것을 공직자가 직접 취득한 것과 같이 평가하는 법리(s27)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "업무처리 중 알게 된 비밀을 이용하여 피고인의 처 명의로 이 사건 토지를 매수한 다음" -/
  f1 : w.asset = some .tangible
  /-- [s39] 원문: "업무처리 중 알게 된 비밀을 이용하여 피고인의 처 명의로 이 사건 토지를 매수한 다음" -/
  f2 : w.link = some .acquired
  /-- [s18] 원문: "이 사건 부동산을 취득하거나 제3자로 하여금 취득하게 하였다고 판단한 조치는 정당한 것으로 수긍할 수 있고" -/
  f3 : w.crimeFact = some .convicted
  /-- [s39] 원문: "위 토지의 제1심판결 선고시의 시가 상당액을 추징액으로 산정하면서" -/
  f4 : w.valuedAt = some .ruling

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    link := some .acquired
    crimeFact := some .convicted
    valuedAt := some .ruling }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do7725
