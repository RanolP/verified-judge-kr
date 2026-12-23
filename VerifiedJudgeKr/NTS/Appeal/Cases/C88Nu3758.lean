import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1988-09-27 선고 88누3758 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-27_88누3758.md` (sha256 `018aae935642c724…`).
문장 대장: `docs/nts55/ledger/88누3758.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C88Nu3758

namespace I1

/-!
## 쟁점 88누3758-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s15] 원문: "그 결정을 심사청구에 대한 기각결정으로 보아 어차피 이사건 행정소송이 그 전심절차를 적법히 거쳤다고 판단한 것은 정당하고"

**미증명** (rule_gap): 쟁점은 실질적 요건에 관한 보정요구 불응을 이유로 한 각하결정을 기각결정으로 보아 전심절차를 거친 것으로 볼 수 있는가이다. 규칙에는 각하결정과 기각결정을 가르는 어휘도, 잘못된 각하결정을 기각결정으로 보는 법리도 없다(rules_notes: 79누51, 88누3758의 법리는 규칙 밖). 그 밖에 Exhausted에 필요한 청구기간 준수(처분 통지일·심사청구일), 심판청구 여부, 제소일에 관한 문장도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고의 심사청구에 대하여 국세청장이" -/
  f1 : w.tax = .national
  /-- [s15] 원문: "원고의 심사청구에 대하여 국세청장이" -/
  f2 : (w.claim .review).made = true
  /-- [s15] 원문: "그 심사청구를 각하한 결정을 한 것" -/
  f3 : ∃ d, (w.claim .review).decided = some d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true, decided := some 19860101 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C88Nu3758
