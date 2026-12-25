import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2026-08-13 선고 2026두30542 (부가가치세부과처분무효확인등청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-08-13_2026두30542.md` (sha256 `60a20b823c8cc609…`).
문장 대장: `docs/nts81/ledger/2026두30542.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2026Du30542

namespace I1

/-!
## 쟁점 2026두30542-1 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s41] 원문: "원심의 판단에 상고이유 주장과 같이 국세기본법 시행령 제63조의15에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: decision_not_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "과세전적부심사 결정이 있었던 2023. 12. 20.까지 해당 과세처분을 유보하였다가 이 사건 처분을 하였으므로" -/
  f1 : w.reviewStage = some .decided

theorem holding (w : World) (hf : Findings w) : ¬ WaitDefect w := by
  exact not_wait_of_decided w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reviewStage := some .decided }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2026Du30542
