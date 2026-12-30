import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2007-03-15 선고 2006마75 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2007-03-15_2006마75.md` (sha256 `8c4d4da80e09e6ce…`).
문장 대장: `docs/seiz246/ledger/2006마75.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2006Ma75

namespace I1

/-!
## 쟁점 2006마75-1 — 보정용

법원의 결론: 명령을 취소해야 하는 항고사유다
[s13] 원문: "이 사건 채권압류 및 추심명령은 더 이상 유지될 수 없게 되었다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: title_cancelled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "가집행선고부 판결 정본에 기하여 발령되었는데, 그 후 재항고인의 항소를 받아들여 위 판결을 취소하고 채권자의 청구를 기각한다는 내용의 항소심판결이 선고되었으므로" -/
  f1 : w.ground = some .titleCancelled
  /-- [s12] 원문: "이 사건 채권압류 및 추심명령은" -/
  f2 : w.order = some .collect
  /-- [s14] 원문: "재항고이유의 주장은 이유 있다" -/
  f3 : w.final = some false

theorem holding (w : World) (hf : Findings w) : ProperGround w := by
  exact ⟨hf.f3, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .titleCancelled
    order := some .collect
    final := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2006Ma75
