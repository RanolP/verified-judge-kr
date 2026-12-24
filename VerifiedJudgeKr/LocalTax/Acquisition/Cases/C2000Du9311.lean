import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2002-07-12 선고 2000두9311 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-12_2000두9311.md` (sha256 `e507fb5ae08165c1…`).
문장 대장: `docs/acq7/ledger/2000두9311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2000Du9311

namespace I2

/-!
## 쟁점 2000두9311-2 — 보정용

법원의 결론: 성립하지 않는다
[s14] 원문: "원심판결에는 취득세법상 취득에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 원고가 해지를 원인으로 한 이전등기를 마치지 않았다는 사실을 인정사실 문장이 직접 말하지 않는다(원심은 "등기 경료 여부에 관계없이"라고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산 지분의" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "명의신탁 해지를 원인으로 소유권이전등기 청구소송을 제기하여" -/
  f2 : w.cause = .nomineeRecovery

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .nomineeRecovery }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2000Du9311
