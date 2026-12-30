import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1991-11-12 선고 91다27228 (공유물반환)

원문: precedent-kr `민사/대법원/대법원_1991-11-12_91다27228.md` (sha256 `b20f27ba315ea97d…`).
문장 대장: `docs/coown265/ledger/91다27228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C91Da27228

namespace I1

/-!
## 쟁점 91다27228-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "합리적인 현물분할이 가능한 것인지 다시 심리하여 보아야 할 것이다"

**미증명** (court_undetermined): 원심이 든 사정만으로는 현물분할이 어렵다거나 가액이 현저히 줄 염려가 있다는 판단을 수긍하기 어렵다고 하고(s14) 합리적인 현물분할이 가능한지 다시 심리하라며 파기환송했다. 현물분할이 가능하다고 결론 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "대금분할을 명하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C91Da27228
