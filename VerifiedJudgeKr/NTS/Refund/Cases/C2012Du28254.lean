import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-11-27 선고 2012두28254 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-11-27_2012두28254.md` (sha256 `641fb32832efdfd3…`).
문장 대장: `docs/nts45/ledger/2012두28254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du28254

namespace I1

/-!
## 쟁점 2012두28254-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s11] 원문: "원심의 이러한 판단은 정당하고, 거기에 국세기본법 제45조의2 제2항, 국세기본법 시행령 제25조의2에서 규정하는 후발적 경정청구 사유에 관한 법리를 오해하는 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: interpretation, other_case_ruling
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "합병 전 주식회사 국민은행의 1999 사업연도 법인세에 대한 판결에서 동종 쟁점에 관하여 다른 판단이 이루어졌다는 사유" -/
  f1 : w.event = .otherCaseRuling
  /-- [s10] 원문: "합병 전 주식회사 주택은행의 1998 내지 2001 각 사업연도 법인세 신고" -/
  f2 : w.levy = .corporate

theorem holding (w : World) (hf : Findings w) : ¬ SubsequentOk w := by
  apply not_subsequent_of_not_ground
  simp [Ground, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .otherCaseRuling
    levy := .corporate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du28254
