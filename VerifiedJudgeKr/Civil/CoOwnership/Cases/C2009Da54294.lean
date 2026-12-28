import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2009-12-10 선고 2009다54294 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2009-12-10_2009다54294.md` (sha256 `7f957b392e469bab…`).
문장 대장: `docs/coown265/ledger/2009다54294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2009Da54294

namespace I1

/-!
## 쟁점 2009다54294-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "특약승계의 요건에 관한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 법원은 특약이 지분권의 본질적 부분을 침해한다고 "볼 여지가 있는바"라고만 했고(s9), 원고가 알고 취득했는지는 심리하게 하려고 파기환송했다. 원고가 알았음이 인정되지 않는 이상 승계된다고 보기 어렵다는 조건부 판단만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 토지를 무상으로 점유·사용할 수 있도록 한다는 내용으로 사용수익·관리에 대한 특약(이하 ‘이 사건 특약’이라 한다)을 한 사실" -/
  f1 : w.pact = some true
  /-- [s7] 원문: "원고가 2006. 3. 16. 임의경매절차에서 이 사건 토지 중 소외 2 소유 1/9 지분(이하 ‘이 사건 지분’이라 한다)을 취득한 사실" -/
  f2 : w.pactSuccessor = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pact := some true
    pactSuccessor := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2009Da54294
