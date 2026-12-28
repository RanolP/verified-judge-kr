import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1999-07-28 선고 99마2815_2816 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_1999-07-28_99마2815_2816.md` (sha256 `ab27033c1e12e1be…`).
문장 대장: `docs/seiz246/ledger/99마2815_2816.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Ma2815_2816

namespace I1

/-!
## 쟁점 99마2815_2816-1 — 보정용

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s7] 원문: "이 사건 예금채권이 개정된 사립학교법이 정한 압류금지 대상이 되는 채권에 해당하는지 여부를 심리한 다음, 이 사건 채권압류 및 추심명령의 적법 여부를 판단하여야 할 것인바"

**미증명** (court_undetermined): 이 사건 예금채권이 별도 계좌로 관리되는 수업료 기타 납부금 수입에 대한 예금채권인지 심리하라고 파기환송했다. 압류금지 여부의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "아직 확정되지 아니한 이 사건 채권압류 및 추심명령" -/
  f1 : w.order = some .collect

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s6] 원문: "위 규정은 아직 확정되지 아니한 이 사건 채권압류 및 추심명령에 적용되어야 하므로" -/
  a1 : w.banInForce = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.kind = some .schoolFeeAccount → Exempt w := by
  intro h
  exact .special h (by simp) ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    banInForce := some true
    order := some .collect }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C99Ma2815_2816
