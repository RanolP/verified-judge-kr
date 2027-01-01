import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-12-21 선고 2018다303653 (손해배상(기)[일제 강제동원 피해자들이 일본 기업을 상대로 불법행위로 인한 위자료 지급을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2023-12-21_2018다303653.md` (sha256 `42b03e5e1d75d29c…`).
문장 대장: `docs/tort766/ledger/2018다303653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da303653

namespace I4

/-!
## 쟁점 2018다303653-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s31] 원문: "같은 취지의 원심의 위와 같은 판단에 상고이유 주장과 같이 소멸시효에 관한 법리 등을 오해하여 판결 결과에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: forced_labor_bar
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고들이 이 사건 소를 제기한 2014. 2. 27." -/
  f1 : w.claimDate = some 20140227
  /-- [s15] 원문: "강제동원 피해자의 일본 기업에 대한 위자료청구권" -/
  f2 : w.forcedLabor = true

theorem holding (w : World) (hf : Findings w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20181030, 20140227, relief_of_ruled (.forcedLabor hf.f2 rfl), hf.f1, ?_⟩)
  exact .within6 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20140227
    forcedLabor := true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2018Da303653
