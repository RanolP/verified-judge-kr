import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2011-03-10 선고 2010다92506 (공유물 분할)

원문: precedent-kr `민사/대법원/대법원_2011-03-10_2010다92506.md` (sha256 `c931e119586d8884…`).
문장 대장: `docs/coown265/ledger/2010다92506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2010Da92506

namespace I1

/-!
## 쟁점 2010다92506-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "원심의 위와 같은 판단에는 공유물분할에 관한 법리를 오해한 위법이 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "같은 리 산 128-9 임야 476㎡는 원고의 단독소유로, 같은 리 산 128-8 임야 817㎡는 피고의 단독소유로 분할하고" -/
  f1 : w.method = some .inKind
  /-- [s12] 원문: "같은 리 산 128-7 임야 2,717㎡ 중 325.35/2,717 지분은 피고의 소유로, 나머지 2,391.65/2,717 지분은 원고의 소유로 공유지분만을 조정한 제1심판결을 그대로 유지하였으나" -/
  f2 : w.claimantLeftWithOpponent = some true

theorem holding (w : World) (hf : Findings w) : MethodUnlawful w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl hf.f1, Or.inl hf.f2⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .inKind
    claimantLeftWithOpponent := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2010Da92506
