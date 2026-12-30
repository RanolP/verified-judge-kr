import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2004-10-14 선고 2004다30583 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2004-10-14_2004다30583.md` (sha256 `9c897869e0d599b6…`).
문장 대장: `docs/coown265/ledger/2004다30583.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2004Da30583

namespace I1

/-!
## 쟁점 2004다30583-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "이러한 방법에 의한 공유물분할이 공평한 분할이 되는지 여부에 관하여 전혀 심리하지도 않고"

**미증명** (court_undetermined): 법원은 가격배상도 현물분할의 하나로 허용된다는 법리를 밝혔을 뿐, 이 사건에서 가격배상이 공평한지와 경매분할이 옳은지는 심리가 모자라다며 결론을 내지 않고 파기환송했다(s13). 원심의 '현물분할은 곤란하거나 가액이 감손될 염려가 있다'는 인정(s7)은 이 법원이 받아들이지 않았으므로 전제로 옮기지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "경매에 부쳐 매각한 대금을 그 공유지분의 비율로 분할함이 상당하다고 판단하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2004Da30583
