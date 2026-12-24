import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1990-06-22 선고 89누6853 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-22_89누6853.md` (sha256 `e803da82faed790f…`).
문장 대장: `docs/acq7/ledger/89누6853.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C89Nu6853

namespace I1

/-!
## 쟁점 89누6853-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s18] 원문: "그 한도내에서 위법하다고 판단하였는바"

**미증명** (rule_gap): 다툼은 부대설비 공사가 건축물의 개축에 해당하는지이다. 개축의 정의(제104조 제11호)와 개축 과세 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 지출한 그 소유의 이 사건 건물에 대한 총공사비" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C89Nu6853
