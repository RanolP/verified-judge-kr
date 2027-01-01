import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1996-08-23 선고 95다33450 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1996-08-23_95다33450.md` (sha256 `0c0aa2b991d952b0…`).
문장 대장: `docs/tort766/ledger/95다33450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da33450

namespace I1

/-!
## 쟁점 95다33450-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s42] 원문: "원심이 이 사건 사고발생시부터 원고의 손해배상청구권의 소멸시효가 진행된다고 본 것은 소멸시효 기산점에 관한 법리를 오해하여 판결에 영향을 미친 위법을 저질렀다고 하겠다"

이 판결이 스스로 세운 법리로 증명함: victim_blamed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "1994. 8. 6.에 이 사건 소가 제기된" -/
  f1 : w.claimDate = some 19940806
  /-- [s24] 원문: "위증한 사실이 밝혀져 1994. 6. 22. 유죄판결이 선고되고 그 판결은 그 무렵 확정되었다" -/
  f2 : ∃ x, w.blameReversedOn = some x ∧ 19940622 ≤ x

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  obtain ⟨x, hx, hle⟩ := hf.f2
  exact ⟨19940806, hf.f1, not_done_of_unknown (n := x) (fun e he => .blamed _ hx he) (le_addYears_of_le hle (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19940806
    blameReversedOn := some 19940630 }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19940630, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C95Da33450
