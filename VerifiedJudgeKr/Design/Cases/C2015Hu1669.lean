import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2018-07-20 선고 2015후1669 (등록무효(디)(디자인등록출원서상 창작자 허위 기재 사건))

원문: precedent-kr `특허/대법원/대법원_2018-07-20_2015후1669.md` (sha256 `d701e6f346f85982…`).
문장 대장: `docs/design33/ledger/2015후1669.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2015Hu1669

namespace I1

/-!
## 쟁점 2015후1669-1 — 보정용

법원의 결론: 주장된 거절·무효 사유가 없다
[s11] 원문: "등록무효사유에 해당하는 것으로 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: successor_files
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "디자인등록을 받을 수 있는 권리의 승계인에 의하여 출원된 이상" -/
  f1 : w.filerSucceeded = some true
  /-- [s11] 원문: "그 출원서에 창작자가 사실과 다르게 기재되어 있다는 사정" -/
  f2 : w.creatorMisstated = true

theorem holding (w : World) (hf : Findings w) : ¬ NotEntitled w := by
  simp [NotEntitled, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filerSucceeded := some true
    creatorMisstated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015후1669-2 — 보정용

법원의 결론: 주장된 거절·무효 사유가 없다
[s15] 원문: "서로 유사한 것으로 볼 수 없다"

**미증명** (vocab_gap): 순환: 두 디자인이 유사하지 않다는 평가(¬ similar)를 받아야 선다. 상고이유 제2점에서 다툰 바로 그 점이다.
-/

end I2

namespace I3

/-!
## 쟁점 2015후1669-3 — 보정용

법원의 결론: 주장된 거절·무효 사유가 없다
[s16] 원문: "비교대상디자인으로부터 용이하게 창작될 수도 없다"

**미증명** (vocab_gap): 순환: 쉽게 창작할 수 없다는 평가(¬ easy)를 받아야 선다. 상고이유 제2점에서 다툰 바로 그 점이다.
-/

end I3

end VJK.Design.Cases.C2015Hu1669
