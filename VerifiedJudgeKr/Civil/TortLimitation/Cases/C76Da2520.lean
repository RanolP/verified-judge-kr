import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1977-02-22 선고 76다2520 (손해배상등)

원문: precedent-kr `민사/대법원/대법원_1977-02-22_76다2520.md` (sha256 `ec8bb654a955569c…`).
문장 대장: `docs/tort766/ledger/76다2520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C76Da2520

namespace I1

/-!
## 쟁점 76다2520-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s8] 원문: "원고의 이 사건 손해배상 청구권의 소멸시효기산점은 행정소송판결이 취소확정된 때라할 것인데도 불구하고, 원심은 이와 다른 견해에서 공매처분에 의한 소유권이전등기가 경료된 때로부터 시효가 진행된다고 판단한 것은 소멸시효기산점에 관한 법리를 오해한 잘못이 있다 할 것이고"

**미증명** (no_facts): 대법원은 손해가 행정소송판결 확정으로 공매처분이 취소된 때 비로소 발생했고 그때가 기산점이라고 판단했으나(s8), 그 날짜(1974.2.26)는 s7에서 원고의 청구 내용을 소개하는 구절('…취소됨으로써 원고는 그 소유권을 잃었다고 하여 손해배상을 청구하는 이 사건에서')에만 나오고 법원이 인정한 사실로 적혀 있지 않다. 소 제기일을 말하는 문장도 없다. 그래서 tortOn의 날짜와 claimDate를 옮길 수 없어 ¬ LongLapsed w를 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고의 위법한 공매처분으로 인하여 그 전전매수인인 원고에게 손해가 발생하였고, 피고가 원고에게 그 손해를 배상할 책임이 있다 하더라도" -/
  f1 : w.basis = .tort
  /-- [s7] 원문: "피고예하의 성동세무서장이 행한" -/
  f2 : w.debtor = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C76Da2520
