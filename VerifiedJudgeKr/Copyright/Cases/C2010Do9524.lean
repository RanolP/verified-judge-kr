import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-02-23 선고 2010도9524 (저작권법 위반)

원문: precedent-kr `형사/대법원/대법원_2012-02-23_2010도9524.md` (sha256 `70a2861fa0f8d9bd…`).
문장 대장: `docs/copyright/ledger/2010도9524.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Do9524

namespace I1

/-!
## 쟁점 2010도9524-1 — 보정용

법원의 결론: 적법한 고소 없음(공소기각)
[s10] 원문: "공소기각을 선고한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: complaint_form
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피해자가 경찰청 인터넷 홈페이지를 통해 이 사건 신고민원을 접수한 것" -/
  f1 : w.complaintOnlyByWebPortal

theorem holding (w : World) (hf : Findings w) : ComplaintInvalid w := by
  exact .webPortal hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    complaintOnlyByWebPortal := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2010Do9524
