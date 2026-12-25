import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2020-01-16 선고 2019두53075 (취득세등경정거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2020-01-16_2019두53075.md` (sha256 `aa992fb1e2fc2df6…`).
문장 대장: `docs/acq7/ledger/2019두53075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2019Du53075

namespace I1

/-!
## 쟁점 2019두53075-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s30] 원문: "원심의 판단은 앞에서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 다툼은 정비기반시설 무상양도의 취득시기(사업시행인가일 대 준공인가통지일)와 제척기간이다. 취득시기·제척기간 조문이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고에게 무상으로 양도되었다" -/
  f2 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두53075-2 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s33] 원문: "이 사건 토지의 취득세 납세의무자에 관한 판단을 누락하는 등의 잘못이 없다"

**미증명** (other): 다툼은 이 토지가 비조합원용이어서 조합이 납세의무자인지이다. "비조합원용 토지"라는 원심 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고에게 무상으로 양도되었다" -/
  f2 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2019Du53075
