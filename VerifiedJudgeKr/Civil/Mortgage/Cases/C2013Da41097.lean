import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2015-11-27 선고 2013다41097 (근저당권말소·근저당권말소)

원문: precedent-kr `민사/대법원/대법원_2015-11-27_2013다41097_41103.md` (sha256 `e86760d84b7dbacc…`).
문장 대장: `docs/mort360/ledger/2013다41097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2013Da41097

namespace I1

/-!
## 쟁점 2013다41097-1 — 검증용(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권을 대위할 수 없다
[s13] 원문: "안산농업협동조합의 근저당권에 대하여 어떠한 권리를 취득하거나 물상대위를 할 수 없다"

**미증명** (no_facts): 순환. 소외인에게 구상권이 없다는 점(noRecourse)이 상고심까지 다툰 핵심이고, 판결문은 그 원자 사실을 "그 판시와 같은 사실과 사정"이라고만 하고 적지 않았다. 원심의 평가(s12)를 전제로 받으면 결론이 바로 나오므로 받지 않았다. 구상권이 없다면 물상대위하지 못한다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 지분에 대한 선순위공동저당권자인 안산농업협동조합의 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s12] 원문: "소외인이 공유하는 이 사건 부동산에 관하여 근저당권자를 안산농업협동조합, 채무자를 원고" -/
  f2 : w.ownerA = some .surety
  /-- [s12] 원문: "원고(반소피고, 이하 ‘원고’라고만 한다)와 소외인이 공유하는 이 사건 부동산에 관하여 근저당권자를 안산농업협동조합, 채무자를 원고" -/
  f3 : w.ownerB = some .debtor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noRecourse → ViaSuretyBarred w := by
  exact fun h => ⟨hf.f1, hf.f2, hf.f3, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true,
    ownerA := some .surety,
    ownerB := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2013Da41097
