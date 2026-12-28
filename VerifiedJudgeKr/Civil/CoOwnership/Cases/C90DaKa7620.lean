import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1990-08-28 선고 90다카7620 (건물철거)

원문: precedent-kr `민사/대법원/대법원_1990-08-28_90다카7620.md` (sha256 `d78c3fc56a8f6846…`).
문장 대장: `docs/coown265/ledger/90다카7620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C90DaKa7620

namespace I1

/-!
## 쟁점 90다카7620-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "심리하여 이에 터잡아 분할방법을 정하여야 할 것인데 원심이 여기에 이르지 아니한 것은 공유물의 재판상 분할방법을 오해하여 심리를 미진한 것이라 할 것이고"

**미증명** (court_undetermined): 현물분할이 가능한지, 과부족을 돈으로 조정하는 분할이 필요하고 합리적인지를 더 심리하라며 파기환송했다. 현물분할이 곤란하지 않다거나 가액이 현저히 줄 염려가 없다고 판단한 것은 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "직권으로 이를 경매에 부쳐 그 매각대금을 공유자들에게 분배할 것을 명하고" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C90DaKa7620
