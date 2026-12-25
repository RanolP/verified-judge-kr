import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-04-11 선고 2017두55268 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두55268.md` (sha256 `fb3f5c01cd70f6b2…`).
문장 대장: `docs/gift2/ledger/2017두55268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2017Du55268

namespace I1

/-!
## 쟁점 2017두55268-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s16] 원문: "원고에 대하여 구 상증세법 제40조 제1항 제2호 (나)목을 근거로 과세할 수 없다는 원심의 결론은 정당하고"

**미증명** (other): [전제 불수용] 상고심이 원심 이유 설시 일부가 적절하지 않다며 결론만 수긍했다. 인수인이 아니라는 원심의 목적 판단을 전제로 쓸 수 없고, 상고심의 자체 판단 이유는 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2017두55268-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s38] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (other): [전제 불수용] §42③ 예외의 두 요건 중 원고와 거래 상대방 사이에 특수관계가 없다는 사실이 적혀 있지 않다. 결론 문장에서 두 요건을 쪼개 받지 않았다. §2④ 부분도 종합 판단 문장뿐이다. 원심은 "단정하기 어렵다"고만 했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "그 자체로 사업상 목적이 있는 거래에 해당한다" -/
  a1 : ¬ w.onlyTaxPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ Holds w .reconstructed := by
  exact fun h => ha.a1 h.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2017Du55268
