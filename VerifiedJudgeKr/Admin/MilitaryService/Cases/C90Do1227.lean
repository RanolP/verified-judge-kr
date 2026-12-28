import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1990-08-14 선고 90도1227 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1990-08-14_90도1227.md` (sha256 `e717491f2428d7d6…`).
문장 대장: `docs/mil88/ledger/90도1227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C90Do1227

namespace I1

/-!
## 쟁점 90도1227-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s10] 원문: "방위소집통지 역시 무효라 할 것이다"

**미증명** (no_facts): 해고의 효력이 아직 생기지 않았다는 것은 다툰 점에 대한 법원의 평가("그 효력이 발생하지 않은 피고인에 대한 해고")뿐이고, 해고통지가 언제 닿았는지 같은 사실이 판결문에 없다. 평가를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "특례보충역 편입취소처분" -/
  f1 : w.specialReserve = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    specialReserve := some true }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C90Do1227
