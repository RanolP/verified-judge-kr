import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2002-02-08 선고 2001두2638 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-02-08_2001두2638.md` (sha256 `16ad2201bf07df7f…`).
문장 대장: `docs/acq7/ledger/2001두2638.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2001Du2638

namespace I1

/-!
## 쟁점 2001두2638-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s8] 원문: "원심판결에는 취득세 등의 납세의무에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 다툼은 타인 명의의 신고납부로 원고의 원시취득 납세의무가 이행·소멸되는지이다. 규칙은 납세의무의 성립만 다루고 신고에 의한 확정·이행·소멸 조문이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "원고가 그의 자금으로 이 사건 건물을 완공하였으나" -/
  f1 : w.subject = .newBuilding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2001Du2638
