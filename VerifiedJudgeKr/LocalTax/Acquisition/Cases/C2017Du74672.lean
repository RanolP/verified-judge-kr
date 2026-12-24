import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-04-26 선고 2017두74672 (취득세부과처분일부취소)

원문: precedent-kr `세무/대법원/대법원_2018-04-26_2017두74672.md` (sha256 `ff1ebdedbadafec8…`).
문장 대장: `docs/acq7/ledger/2017두74672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du74672

namespace I1

/-!
## 쟁점 2017두74672-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s19] 원문: "취득세의 세율은 이 사건 조항에 따른 세율이라고 봄이 타당하다"

**미증명** (rule_gap): 다툼은 등기하지 않은 상속 취득에 적용할 세율이다. 세율 조문이 규칙에 없고, 상속 취득의 성립만 증명하면 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 부동산" -/
  f1 : w.subject = .property
  /-- [s19] 원문: "상속을 원인으로" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du74672
