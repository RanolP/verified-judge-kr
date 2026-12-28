import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2023-03-16 선고 2023도751 (사기·주민등록법위반·사서명위조·위조사서명행사·절도·업무방해)

원문: precedent-kr `형사/대법원/대법원_2023-03-16_2023도751.md` (sha256 `f7ab35b59335b742…`).
문장 대장: `docs/jeop326/ledger/2023도751.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2023Do751

namespace I1

/-!
## 쟁점 2023도751-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s12] 원문: "원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 통고처분의 효력에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 순환: 공소사실이 통고처분된 범칙행위와 동일하다는 원심 판단(s11)이 공소기각의 이유 자체이고 검사가 그 공소기각을 상고로 다투었으므로 전제로 받지 않았다. 통고 이유에 적힌 범칙행위와 공소사실의 내용, 다른 사람의 이름을 써서 통고처분을 받은 사정은 이 판결에 적혀 있지 않다. 동일성이 있으면 공소기각 사유가 있다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이미 통고처분이 이루어진 범칙행위" -/
  f1 : w.prior = some .minorNotice
  /-- [s11] 원문: "이미 통고처분이 이루어진 범칙행위" -/
  f2 : w.noticeIssued = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.noticePaid = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.noticeObjected = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.quickClaimRejected = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.relation = some .sameFact → Dismiss327 w := by
  intro h
  exact dismiss_of_notice w ⟨Or.inr hf.f1, hf.f2, by simp [hf.f3], by simp [hf.f4], by simp [hf.f5], h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .minorNotice
    noticeIssued := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2023Do751
