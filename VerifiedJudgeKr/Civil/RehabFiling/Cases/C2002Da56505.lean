import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2003-02-11 선고 2002다56505 (정리채권확정의소)

원문: precedent-kr `민사/대법원/대법원_2003-02-11_2002다56505.md` (sha256 `0c7869961a0c9e81…`).
문장 대장: `docs/rehab152/ledger/2002다56505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2002Da56505

namespace I1

/-!
## 쟁점 2002다56505-1 — 검증용(사후 검증)

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s8] 원문: "1월이 지난 2001. 3. 16. 제기되어 부적법하다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: confirm_suit_no_late
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "회사정리법" -/
  f1 : w.act = .cra
  /-- [s8] 원문: "이 사건 정리채권 확정의 소는" -/
  f2 : w.route = some .confirmSuit
  /-- [s8] 원문: "정리채권에 관한 권리의 조사가 있은 2001. 1. 27." -/
  f3 : w.examEnd = some 20010127
  /-- [s8] 원문: "2001. 3. 16. 제기되어" -/
  f4 : w.routeOn = some 20010316

theorem holding (w : World) (hf : Findings w) : ¬ RouteBase w := by
  rintro ⟨_, h⟩
  simp only [hf.f2, InWindow, hf.f3, hf.f4, WithinMonth] at h
  rcases h with ⟨_, _, _, h | ⟨h, _⟩⟩ <;> revert h <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    route := some .confirmSuit
    examEnd := some 20010127
    routeOn := some 20010316 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2002Da56505
