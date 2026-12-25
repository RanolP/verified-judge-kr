import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-09-13 선고 2015두57345 (취득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-09-13_2015두57345.md` (sha256 `a187f05cddfd790c…`).
문장 대장: `docs/acq7/ledger/2015두57345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du57345

namespace I1

/-!
## 쟁점 2015두57345-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "이 사건 처분이 적법하다고 본 원심의 결론은 정당하고"

**미증명** (rule_gap): 다툼은 등기 뒤 조건 성취로 대금이 감액된 것이 경정청구 사유인지이다. 과세표준과 경정청구 조문이 규칙에 없고, 취득 성립만 증명하면 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들이 이 사건 아파트를 각 분양받은 후" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "아파트에 관한 각 소유권이전등기를 마친 사실" -/
  f2 : w.registeredOwn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2015Du57345
