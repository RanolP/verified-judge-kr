import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-12-29 선고 2019두19 (증여세과세처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-12-29_2019두19.md` (sha256 `22c4399fcfac8e73…`).
문장 대장: `docs/gift38/ledger/2019두19.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2019Du19

namespace I1

/-!
## 쟁점 2019두19-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s41] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하도록 원심법원에 환송"

**미증명** (court_undetermined): 거래 관행상 정당한 사유 주장 배척은 수긍했으나, 변동 전후 가액을 합병규정 준용으로 다시 산정하라고 환송해 처분의 적법 여부를 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상증세법 제42조 제1항 제3호로 변경하였다" -/
  f1 : w.basis = some .reorg
  /-- [s9] 원문: "‘주식의 포괄적 교환계약’을 체결" -/
  f2 : w.comprehensiveExchange = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    comprehensiveExchange := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2019Du19
