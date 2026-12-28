import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2011-09-29 선고 2011후873 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2011-09-29_2011후873.md` (sha256 `cc1ac85290bbef35…`).
문장 대장: `docs/design33/ledger/2011후873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2011Hu873

namespace I1

/-!
## 쟁점 2011후873-1 — hold-out(사후 검증)

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s21] 원문: "비교대상디자인 1에 의하여 용이하게 창작할 수 있는 디자인이라고 보는 것이 타당하다"

**미증명** (vocab_gap): 순환: 통상의 지식을 가진 자가 비교대상디자인 1에 의하여 쉽게 창작할 수 있다는 평가(easy)를 받아야만 선다. 그것이 다툰 쟁점이다. 출원일과 비교대상디자인 1의 공지 시기도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "비교대상디자인 1에 의하여" -/
  f1 : w.basis = some .priorDesigns

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .priorDesigns }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2011Hu873
