import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1987-01-20 선고 86누490 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-01-20_86누490.md` (sha256 `3d2eca8df8f62250…`).
문장 대장: `docs/nts55/ledger/86누490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C86Nu490

namespace I1

/-!
## 쟁점 86누490-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s10] 원문: "심판청구에 대한 결정의 통지를 받은 날로부터 60일내에 제기되지 아니하였다는 이유로 부적법하다 하여 각하하였는 바"

**미증명** (no_facts): 판결문에는 원심이 심판청구 결정 통지일부터 60일 안에 제소되지 않았다고 보아 각하했다는 것만 있고, 결정 통지일과 소 제기일이 적혀 있지 않다. 날짜가 없어 SuitWithin의 부정을 계산할 수 없다. 세목을 말하는 문장도 이유 부분에 없다(사건명과 적용 조문에서 짐작될 뿐이다). 대법원의 판단은 제소기간이 직권조사 사항이라는 점뿐이고 원심의 결론을 그대로 유지했다. 기간 도과 자체는 결론이므로 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "심판청구에 대한 결정의 통지를 받은 날로부터" -/
  f1 : (w.claim .tribunal).made = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C86Nu490
