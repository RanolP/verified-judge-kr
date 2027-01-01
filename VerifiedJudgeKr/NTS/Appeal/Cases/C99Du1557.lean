import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2000-09-26 선고 99두1557 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-26_99두1557.md` (sha256 `b969d874eed7abe1…`).
문장 대장: `docs/nts55/ledger/99두1557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C99Du1557

namespace I3

/-!
## 쟁점 99두1557-3 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s19] 원문: "이 사건 소는 적법하다고 할 것이므로"

**미증명** (no_facts): s19의 전치절차 표현을 priorMerits로 받을지 정해지지 않음. 정당한 사유(Excused)의 두 갈래 모두 w.priorMerits = true(다투는 처분이 아닌 다른 처분에 대한 심사청구·심판청구에 각하 아닌 본안 결정이 있었다)를 요구한다. 판결문은 최초처분에 대하여 "이의신청을 제기하여 전심절차를 밟았"다(s17), "전치절차를 적법하게 거쳐"(s19)라고만 하고, 심사청구·심판청구에 대한 결정이 있었는지와 그 내용(기각·각하·기각 간주)을 말하는 구절이 없다. "적법하게 거쳐"는 평가이고 본안 결정의 존재를 말하지 않으므로 priorMerits로 옮기지 않았다. 나머지 요건(소송 중 변경 처분, 위법사유 공통, 판단 기회, 가혹함)은 모두 구절이 있어, priorMerits만 있으면 결론이 나온다는 것을 부분 증명으로 남겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 소송계속중인 1997. 6. 30. 종전 처분을 전부 취소한 후 최종적으로 같은 해 7월 8일 같은 금액인 938,079,720원을 협의분할 내용에 따라 다시 안분하여 상속세 부과처분을 한 사실" -/
  f1 : w.tax = .national
  /-- [s17] 원문: "이 사건 소송계속중인 1997. 6. 30. 종전 처분을 전부 취소한 후 최종적으로 같은 해 7월 8일 같은 금액인 938,079,720원을 협의분할 내용에 따라 다시 안분하여 상속세 부과처분을 한 사실" -/
  f2 : w.supersedes = true
  /-- [s17] 원문: "이 사건 최종처분의 일자는 원심의 판단과 같이 1997. 7. 8.로 보인다" -/
  f3 : w.dispDate = some 19970708
  /-- [s17] 원문: "이 사건 최종처분에 대하여는 따로 전심절차를 밟지 않은 사실" -/
  f4 : (w.claim .objection).made = false
  /-- [s17] 원문: "이 사건 최종처분에 대하여는 따로 전심절차를 밟지 않은 사실" -/
  f5 : (w.claim .review).made = false
  /-- [s17] 원문: "이 사건 최종처분에 대하여는 따로 전심절차를 밟지 않은 사실" -/
  f6 : (w.claim .tribunal).made = false
  /-- [s17] 원문: "이 사건 소송계속중인 1997. 6. 30. 종전 처분을 전부 취소한 후 최종적으로 같은 해 7월 8일 같은 금액인 938,079,720원을 협의분할 내용에 따라 다시 안분하여 상속세 부과처분을 한 사실" -/
  f7 : w.priorPair = some .raised

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "당초 처분과 이 사건 최종처분에 있어서 원고들이 주장하는 위법사유는 공통되는 점" -/
  a1 : w.commonGround
  /-- [s19] 원문: "이미 국세청장과 국세심판소로 하여금 기본적 사실관계와 법률문제에 대하여 다시 판단할 수 있는 기회가 부여된 바 있었다는 점" -/
  a2 : w.opportunity
  /-- [s19] 원문: "원고들로 하여금 굳이 또 전심절차를 거치게 하는 것은 가혹하다고 할 것이므로" -/
  a3 : w.harsh

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.priorMerits = true → ExhaustOk w := by
  intro h
  exact exhaustOk_of_excused w (.general h ha.a2 ha.a3 (by simp [IndependentPair, hf.f7]))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19970708
    supersedes := true
    commonGround := True
    opportunity := True
    harsh := True
    priorPair := some .raised }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Appeal.Cases.C99Du1557
