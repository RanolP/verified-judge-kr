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

법원의 결론: 명령을 취소해야 하는 항고사유다
[s8] 원문: "위 채권압류 및 전부명령을 그대로 유지한 원심결정은 나머지 재항고이유에 대하여 살펴볼 필요 없이 위법하게 되었다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 강제집행을 불허한다는 확정판결 정본이 순차로 제출되었으므로" -/
  f1 : w.ground = some .execBarred
  /-- [s8] 원문: "당심에 이르러" -/
  f2 : w.final = some false

theorem holding (w : World) (hf : Findings w) : ProperGround w := by
  exact ⟨hf.f2, Or.inr (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .execBarred
    final := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C99Ma117_118
