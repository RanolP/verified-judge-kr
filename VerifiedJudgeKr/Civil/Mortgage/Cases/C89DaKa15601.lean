import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1989-11-28 선고 89다카15601 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1989-11-28_89다카15601.md` (sha256 `d9376d563849ec32…`).
문장 대장: `docs/mort360/ledger/89다카15601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C89DaKa15601

namespace I1

/-!
## 쟁점 89다카15601-1 — hold-out(사후 검증)

법원의 결론: 그 채권은 근저당권으로 담보되지 않는다
[s12] 원문: "위 경매신청으로 이미 확정된 위 근저당권의 피담보채권에 포함시킬 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: fix_effect, fix_own
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 피담보채무의 불이행을 이유로 1984.1.23. 임의경매신청을 하여" -/
  f1 : w.event .ownAuction = some 19840123
  /-- [s12] 원문: "경매개시결정까지 이루어졌고" -/
  f2 : w.commenced = some true
  /-- [s12] 원문: "1984.6.9.에 소외 김 옥희에게 금 20,000,000원을 대여하였음이 명백하므로" -/
  f3 : w.principalOn = some 19840609

theorem holding (w : World) (hf : Findings w) : ExcludedByFixing w := by
  exact Or.inl ⟨.ownAuction, ⟨Or.inl ⟨_, hf.f1⟩, hf.f2⟩, Or.inr ⟨_, _, hf.f1, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .ownAuction then some 19840123 else none
    commenced := some true
    principalOn := some 19840609 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C89DaKa15601
