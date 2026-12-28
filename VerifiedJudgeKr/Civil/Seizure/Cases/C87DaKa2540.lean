import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1988-02-09 선고 87다카2540 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_1988-02-09_87다카2540.md` (sha256 `901348fe793f7991…`).
문장 대장: `docs/seiz246/ledger/87다카2540.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C87DaKa2540

namespace I1

/-!
## 쟁점 87다카2540-1 — 검증용(사후 검증)

법원의 결론: 압류금지채권이 아니다
[s17] 원문: "자동차손해배상보장법 제19조 등에 의하여 압류가 금지된 채권에 해당된다 할 수는 없는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고(피해자)의 소외 박성식(가해차량 소유자)에 대한교통사고로 인한 손해배상청구권" -/
  f1 : w.kind = some .ordinary

theorem holding (w : World) (hf : Findings w) : NotExempt w := by
  exact .ordinary hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .ordinary }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C87DaKa2540
