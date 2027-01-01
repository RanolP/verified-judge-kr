import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2004-07-09 선고 2003마1806 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2004-07-09_2003마1806.md` (sha256 `1805f89748f807c2…`).
문장 대장: `docs/seiz246/ledger/2003마1806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2003Ma1806

namespace I1

/-!
## 쟁점 2003마1806-1 — 검증용(사후 검증)

법원의 결론: 명령을 취소해야 하는 항고사유다
[s7] 원문: "즉시항고를 받아들여 이 사건 채권압류 및 전부명령을 취소하여야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: title_cancelled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "재항고인이 즉시항고를 제기한 후 원심법원에 판시 가집행의 선고가 있는 판결을 취소한 항소심 판결의 사본을 제출하였던 사실" -/
  f1 : w.ground = some .titleCancelled
  /-- [s7] 원문: "이 사건 채권압류 및 전부명령의 기초가 된 판시 가집행의 선고가 있는 판결" -/
  f2 : w.order = some .transfer
  /-- [s7] 원문: "재항고인이 즉시항고를 제기한 후" -/
  f3 : w.final = some false

theorem holding (w : World) (hf : Findings w) : ProperGround w := by
  exact ⟨hf.f3, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .titleCancelled
    order := some .transfer
    final := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2003Ma1806
