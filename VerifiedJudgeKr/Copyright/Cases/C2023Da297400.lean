import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2025-09-04 선고 2023다297400 (저작권침해금지등)

원문: precedent-kr `민사/대법원/대법원_2025-09-04_2023다297400.md` (sha256 `433a9b9985a4f09b…`).
문장 대장: `docs/copyright/ledger/2023다297400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2023Da297400

namespace I1

/-!
## 쟁점 2023다297400-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s43] 원문: "원고의 저작권 침해를 원인으로 하는 침해금지청구와 손해배상청구를 배척한 원심의 결론은 정당하다"

**미증명** (rule_gap): 개별 표현이 전형적이고(s39) 배치가 흔하다(s40)는 판단은 있으나, 그 조합·배열의 창작성은 "일반적 표현방법에 따른 기능 표현에 불과"(s41)라는 창작성 부정의 정의 문구로만 배척한다. 조합의 창작성을 빼고 규칙을 만들면 요건이 빠지고, s41을 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "사무실을 방문하여 실내를 실측하고 해당 사무실의 인테리어 요청 사항을 반영하여 작성한 3D 도면이다" -/
  f1 : w.drawingFittedToClientSpace

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    drawingFittedToClientSpace := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2023Da297400
