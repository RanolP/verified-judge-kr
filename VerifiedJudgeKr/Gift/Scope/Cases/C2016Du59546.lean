import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-04-11 선고 2016두59546 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2016두59546.md` (sha256 `1500deb1d130fc80…`).
문장 대장: `docs/gift2/ledger/2016두59546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2016Du59546

namespace I1

/-!
## 쟁점 2016두59546-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s55] 원문: "각 적용하여 증여세를 과세할 수 없다"

**미증명** (other): [전제 불수용] 처분 근거 §2④·§40①2·3호·§42①3 가운데 §40①2·3호는 "방법 및 이익이 유사하다고도 보기 어렵다"(s53)는 결론뿐이고, §42③ 예외에 필요한 특수관계 없음이 원고와 거래 상대방 사이의 사실로 적혀 있지 않다(이노셀과 하나은행 사이만 있다, s47). §42③의 정당한 사유(s54)는 긍정형이지만 특수관계 없음과 함께여야 한다. §2④만 부분 증명했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s46] 원문: "원고에게 부를 무상으로 이전하거나 조세를 회피하려는 목적이 존재한다고 볼 수는 없다" -/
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

end I1

end VJK.Gift.ScopeLedger.Cases.C2016Du59546
