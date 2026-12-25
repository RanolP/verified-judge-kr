import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2002-10-11 선고 2002두1953 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-11_2002두1953.md` (sha256 `c06cae2eb014b364…`).
문장 대장: `docs/pit39/ledger/2002두1953.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2002Du1953

namespace I1

/-!
## 쟁점 2002두1953-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (other): 회수불능 판단이 곧 NotAttributed의 정의여서 전제로 받으면 순환이다. 회수불능을 사실에서 끌어내는 조문 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 및 건물의 각 지분을 공유자인 소외인에게 16억 7백만 원에 매도" -/
  f1 : w.item = Item.capital

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.capital }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2002Du1953
