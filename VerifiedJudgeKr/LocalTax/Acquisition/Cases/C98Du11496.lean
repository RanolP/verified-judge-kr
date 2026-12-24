import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1999-10-08 선고 98두11496 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-10-08_98두11496.md` (sha256 `fd21e635251ab391…`).
문장 대장: `docs/acq7/ledger/98두11496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du11496

namespace I1

/-!
## 쟁점 98두11496-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s8] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (vocab_gap): 원고는 이전등기의 말소로 명의를 되찾았다. registeredOwn은 원고 앞 등기를 마친 것이고, 말소에 의한 명의 회복을 나타내는 필드가 없다. 이를 registeredOwn으로 적으면 다툼이 된 점을 전제로 받게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 각 부동산을 양도담보로 제공하여" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "이 사건 각 부동산을 양도담보로 제공하여" -/
  f2 : w.cause = .securityReturn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .securityReturn }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C98Du11496
