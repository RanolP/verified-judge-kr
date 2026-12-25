import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2003-08-19 선고 2001두11090 (취득세부과처분중일부취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-19_2001두11090.md` (sha256 `72d6db1616972915…`).
문장 대장: `docs/acq7/ledger/2001두11090.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2001Du11090

namespace I1

/-!
## 쟁점 2001두11090-1 — 보정용

법원의 결론: 성립하지 않는다
[s9] 원문: "원심의 인정과 판단은 정당하고"

**미증명** (no_facts): 이 사건 아파트의 분양처분 고시가 (성립 판단 시점까지) 없었다는 사실을 인정사실 문장이 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에 대한 이 사건 취득세 부과처분" -/
  f1 : w.subject = .redevelopment

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .redevelopment }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2001Du11090
