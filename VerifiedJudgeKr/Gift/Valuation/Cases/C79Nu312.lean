import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1980-11-11 선고 79누312 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-11-11_79누312.md` (sha256 `bab63c54b6e9b7f1…`).
문장 대장: `docs/inh60/ledger/79누312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C79Nu312

namespace I1

/-!
## 쟁점 79누312-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "원심의 위 사실인정과 판단에 소론과 같은 채증법칙위반, 심리미진 또는 판단유탈이나 소론 상속세법 및 동법 시행령에 관한 법리오해 또는 법률적용의 잘못등 위법이 없으며"

**미증명** (no_facts): 판결문에는 과세관청(피고)이 이 주식을 어떤 방법으로 어떻게 평가했는지 말하는 구절이 없다. 원심이 퇴직금충당금 전액을 부채로 공제해 1주당 3,970원29전으로 산정한 것(s11)과 그것이 정당하다는 판단(s13, s14)만 있고, 피고가 충당금을 공제하지 않았다거나 보충적 평가방법을 잘못 적용했다는 구절(w.method, ¬ w.suppApplied의 근거)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "1975.11.10 동 회사의 이사직에 있던 소외 김용린으로부터 동 회사의 액면가 금 500원의 비상장주식 4,000주를 그 판시와 같은 경위로 주당 금 3,000원씩에 양수한 사실" -/
  f2 : w.baseDate = 19751110
  /-- [s9] 원문: "비상장주식 4,000주" -/
  f3 : w.asset = .unlistedShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19751110
    asset := .unlistedShare }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C79Nu312
