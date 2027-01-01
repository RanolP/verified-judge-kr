import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1991-05-28 선고 91도352 (대마관리법위반,마약법위반,특정범죄가중처벌등에관한법률위반,향정신성의약품관리법위반)

원문: precedent-kr `형사/대법원/대법원_1991-05-28_91도352.md` (sha256 `877a56032478e771…`).
문장 대장: `docs/confisc48/ledger/91도352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C91Do352

namespace I1

/-!
## 쟁점 91도352-1 — 보정용

법원의 결론: 가액 산정의 시점이 틀렸다
[s23] 원문: "원심은 추징가액산정에 관한 법리를 오해한 잘못이 있다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: value_at_ruling
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "범행시 또는 몰수불능시에 가까운 1988.7.30. 현재의 가격을 기준으로 하였음을 알 수 있고" -/
  f1 : w.valuedAt = some .crime ∨ w.valuedAt = some .otherTime

theorem holding (w : World) (hf : Findings w) : ¬ w.timeSpecial → ¬ TimeRight w := by
  intro hs
  rcases hf.f1 with h | h <;> simp [TimeRight, h, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedAt := some .crime }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C91Do352
