import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2022-02-10 선고 2019두50946 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-10_2019두50946.md` (sha256 `ecf6316c5e971979…`).
문장 대장: `docs/adm19/ledger/2019두50946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2019Du50946

namespace I1

/-!
## 쟁점 2019두50946-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "원고 코포레이션이 이 사건 사용료소득의 실질귀속자인지 여부에 관하여 필요한 심리를 다하지 않아"

**미증명** (court_undetermined): 원고 코포레이션이 실질귀속자인지 심리하라며 파기환송했다(s19, s54). 실질귀속자라면 국세기본법 제45조의2 제4항 제3호의 경정청구권이 있다는 법리(s16)까지만 말했다. 그 청구권 규칙은 옮기지 않았다(ledger_gaps.txt).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원천징수분 법인세의 환급을 구하는 경정청구" -/
  f1 : w.request = some .correctionClaim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    request := some .correctionClaim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2019Du50946
