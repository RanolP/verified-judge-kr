import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2015-03-26 선고 2014다233428 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2015-03-26_2014다233428.md` (sha256 `837ef534e291e6a9…`).
문장 대장: `docs/coown265/ledger/2014다233428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2014Da233428

namespace I1

/-!
## 쟁점 2014다233428-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "이러한 원심의 조치에는 공유물분할에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고"

이 판결이 스스로 세운 법리로 증명함: no_forced_coownership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물을 이 사건 분할방법으로 현물분할함이 타당하다고 판단하였다" -/
  f1 : w.method = some .inKind
  /-- [s9] 원문: "(마), (바) 부분은 피고들의 공유로 분할하는 방법" -/
  f2 : w.sameSideLeft = some true
  /-- [s9] 원문: "이 사건 분할방법’이라 한다)에 대해서 반대한다고 하였고" -/
  f3 : w.leftOpposed = some true

theorem holding (w : World) (hf : Findings w) : MethodUnlawful w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl hf.f1, Or.inr ⟨hf.f2, hf.f3⟩⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .inKind
    sameSideLeft := some true
    leftOpposed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2014Da233428
