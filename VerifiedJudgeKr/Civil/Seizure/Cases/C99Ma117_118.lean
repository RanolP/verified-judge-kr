import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1999-08-27 선고 99마117_118 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1999-08-27_99마117_118.md` (sha256 `088a3f76fb42f52c…`).
문장 대장: `docs/seiz246/ledger/99마117_118.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Ma117_118

namespace I1

/-!
## 쟁점 99마117_118-1 — 검증용(사후 검증)

법원의 결론: 적법한 항고사유다
[s8] 원문: "위 채권압류 및 전부명령을 그대로 유지한 원심결정은 나머지 재항고이유에 대하여 살펴볼 필요 없이 위법하게 되었다고 할 것이다"

**미증명** (vocab_gap): 집행불허 확정판결(청구이의 인용)의 정본이 제출된 것은 적법한 취소사유라는 결론이다. Ground.titleCancelled는 집행권원인 재판 자체가 취소된 경우이고, 재판은 그대로인데 그에 기한 집행만 불허된 경우를 말하는 Ground 값이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "당심에 이르러 위 채무명의에 기한 위 부동산가압류해방공탁금의 회수채권에 대한 강제집행을 정지한다는 결정 정본 및 위 강제집행을 불허한다는 확정판결 정본이 순차로 제출되었으므로" -/
  f1 : w.ground = some .stayDocument

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .stayDocument }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C99Ma117_118
