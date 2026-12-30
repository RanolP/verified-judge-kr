import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1979-08-21 선고 79다876 (채권가압류결정에대한이의)

원문: precedent-kr `민사/대법원/대법원_1979-08-21_79다876.md` (sha256 `5b46ebe675967f06…`).
문장 대장: `docs/prov288/ledger/79다876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C79Da876

namespace I1

/-!
## 쟁점 79다876-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s9] 원문: "이로써 가압류결정을 취소할 사유는 되지 못한다 할 것"

**미증명** (no_facts): 채무자가 든 사유가 사정변경이라는 구절이 없어 ground를 적지 못한다. 사건명은 이의사건이나 사건명은 전제가 될 수 없다. 피압류채권의 소멸이 사정변경이 아니라는 부분만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "가압류결정에 의한 피압류채권이 이미 소멸하였다하더라도" -/
  f1 : w.circumstance = some .targetAbsent
  /-- [s9] 원문: "가압류결정에 의한 피압류채권이 이미 소멸하였다하더라도" -/
  f2 : w.measure = some .attachment
  /-- [s9] 원문: "가압류결정에 의한 피압류채권이 이미 소멸하였다하더라도" -/
  f3 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제703조" -/
  f4 : w.citedAct = some .procedure

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Changed w := by
  simp [Changed, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    circumstance := some .targetAbsent
    measure := some .attachment
    form := some .decision
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C79Da876
