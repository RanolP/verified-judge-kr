import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1995-12-08 선고 94도1531 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1995-12-08_94도1531.md` (sha256 `d5554370caeb2301…`).
문장 대장: `docs/jeop326/ledger/94도1531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C94Do1531

namespace I1

/-!
## 쟁점 94도1531-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s11] 원문: "형사소송법 제326조 제2호에 의하여 면소판결을 하여야 할 것인바"

**미증명** (other): 순환: 이 판결이 직권으로 판단한 점은 공소사실이 일반사면령의 대상 죄인지 하나이고, 필요한 w.amnestyCovers는 그 결론([s9] '도로교통법위반의 죄'에 해당하여 사면되었음이 분명하다) 자체다. 사면령의 대상 죄와 죄를 범한 때의 범위를 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "일반사면령(대통령령 제14818호)" -/
  f1 : w.amnesty = some .general

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.amnestyCovers → AmnestyBar w := by
  exact fun h => ⟨hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amnesty := some .general }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C94Do1531
