import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2003-12-11 선고 2002두7227 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-11_2002두7227.md` (sha256 `4b0e8c0c42633a1a…`).
문장 대장: `docs/cit34/ledger/2002두7227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2002Du7227

namespace I1

/-!
## 쟁점 2002두7227-1 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s9] 원문: "대손금과 회수불능에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: booking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "채무자의 무자력으로" -/
  f1 : w.ground = .insolvency
  /-- [s9] 원문: "대손금으로 회계처리되지 아니하였음에도" -/
  f2 : w.booked = false

theorem holding (w : World) (hf : Findings w) : ¬ LossDeductible w := by
  intro h
  rcases h.2.2.2.2.2.2 with h | h
  · rw [hf.f1] at h; cases h
  · rw [hf.f2] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    booked := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2002Du7227
