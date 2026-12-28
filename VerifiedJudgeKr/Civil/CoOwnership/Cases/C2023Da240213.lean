import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-10-26 선고 2023다240213 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2023-10-26_2023다240213.md` (sha256 `0a01b13428b0d0bb…`).
문장 대장: `docs/coown265/ledger/2023다240213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2023Da240213

namespace I1

/-!
## 쟁점 2023다240213-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "불가피하게 경매분할을 할 수밖에 없는 요건에 관한 객관적·구체적 심리 없이"

**미증명** (court_undetermined): 공유자들의 의사에 맞는 현물분할이 가능하다고 보면서도(s22), 기존 점유·사용관계를 해치지 않는 분할이 객관적으로 불가능하거나 가액이 현저히 감손될 것이 명백한지를 판단하였어야 한다며(s24) 심리미진으로 파기환송하였다(s26). 경매분할 요건이 있는지에 관한 최종 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "경매에 의한 대금분할 방법에 따른 공유물분할을 명한 제1심판결을 그대로 유지하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2023Da240213
