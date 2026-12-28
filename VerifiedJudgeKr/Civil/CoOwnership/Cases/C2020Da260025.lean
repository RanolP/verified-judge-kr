import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2023-06-29 선고 2020다260025 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2023-06-29_2020다260025.md` (sha256 `193ba36fdced27f3…`).
문장 대장: `docs/coown265/ledger/2020다260025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2020Da260025

namespace I1

/-!
## 쟁점 2020다260025-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s38] 원문: "공유물분할에 관한 법리 등을 오해함으로써 필요한 심리를 다하지 않아 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 기존 공유자의 점유·사용관계를 해치지 않는 분할 방법이 있는지, 그 방법이 불가능하거나 가액이 현저히 줄 것이 명백한지를 심리하라며 파기환송했다(s37). 피고가 원고 지분을 매수하는 방법일 수 있다고만 하고(s34) 분할 방법을 정하지 않았다. 지분가격 협의가 안 된다는 사정만으로 경매를 명할 수 없고 기존 사용관계를 해치지 않는 방법을 먼저 찾아야 한다는 법리(s22, s23)는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "경매분할을 명하였는바" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2020Da260025
