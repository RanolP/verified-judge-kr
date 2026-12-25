import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1979-02-27 선고 75누253 (행정처분취소(취득세부과처분취소))

원문: precedent-kr `세무/대법원/대법원_1979-02-27_75누253.md` (sha256 `7f12d6c2ba58a191…`).
문장 대장: `docs/acq7/ledger/75누253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C75Nu253

namespace I1

/-!
## 쟁점 75누253-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s17] 원문: "원심의 위 판단은 정당하고"

**미증명** (no_facts): 원고의 주식 취득 전후 지분율, 취득일, 법인 보유 재산이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "과점주주의 주식 증가분을 추가 취득으로 보아" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C75Nu253
