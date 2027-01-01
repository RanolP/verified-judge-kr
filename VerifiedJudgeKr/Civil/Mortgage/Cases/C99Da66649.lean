import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2001-06-01 선고 99다66649 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-06-01_99다66649.md` (sha256 `40dc6d9922902b52…`).
문장 대장: `docs/mort360/ledger/99다66649.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C99Da66649

namespace I1

/-!
## 쟁점 99다66649-1 — 보정용

법원의 결론: 그 채권은 근저당권으로 담보되지 않는다
[s10] 원문: "이 사건 회사정리절차개시결정 이후에 취득한 채권에 관하여도 배당한 것은 부적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fix_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 회사정리절차개시결정" -/
  f1 : w.happened .reorganization = some true
  /-- [s10] 원문: "이 사건 회사정리절차개시결정 이후에 취득한 채권" -/
  f2 : w.arisenAfter .reorganization = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.reorgKeepsOpen → ExcludedByFixing w := by
  exact fun hn => Or.inl ⟨.reorganization, ⟨Or.inr hf.f1, hn⟩, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .reorganization then some true else none
    arisenAfter := fun c => if c = .reorganization then some true else none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C99Da66649
