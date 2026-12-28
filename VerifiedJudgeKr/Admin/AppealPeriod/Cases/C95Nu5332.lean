import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-09-29 선고 95누5332 (건물철거대집행계고처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-09-29_95누5332.md` (sha256 `baf4588e92c6e690…`).
문장 대장: `docs/admappeal27/ledger/95누5332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu5332

namespace I1

/-!
## 쟁점 95누5332-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "송부되었는지 여부에 대하여는 심리·판단하지도 아니한 채"

**미증명** (court_undetermined): 진정서가 처분청이나 재결청에 송부되었는지를 심리하라고 파기환송했다. 송부되었다는 등의 특별한 사정이 없으면 심판청구로 볼 수 없다고만 했다(s9).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1994.4.15. 국민고충처리위원회에 제출한 사실이 인정되므로" -/
  f1 : w.docOn = some 19940415
  /-- [s9] 원문: "원고는 이 사건 각 처분의 시정을 구하는 내용의 진정서를 국민고충처리위원회에 제출하였다" -/
  f2 : w.docAsksReview = some true
  /-- [s9] 원문: "진정서를 국민고충처리위원회에 제출하였다" -/
  f3 : w.docToAgency = some false
  /-- [s7] 원문: "행정심판의 제기기간과 재결청 및 경유절차를 전혀 알리지 아니한 사실이 인정되므로" -/
  f4 : w.notice = some .missing
  /-- [s7] 원문: "행정심판의 제기기간과 재결청 및 경유절차를 전혀 알리지 아니한 사실이 인정되므로" -/
  f5 : w.agencyTold = some false
  /-- [s7] 원문: "이 사건 각 처분을 원고에게 통보함에 있어" -/
  f6 : w.thirdParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (DocCounts w ↔ w.docForwarded = some true) ∧ (w.docForwarded = some true → FiledOn w 19940415) := by
  have h : DocCounts w ↔ w.docForwarded = some true := by simp [DocCounts, hf.f2, hf.f3]
  exact ⟨h, fun x => Or.inr (Or.inl ⟨hf.f1, hf.f2, Or.inr ⟨x, hf.f5⟩⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19940415
    docAsksReview := some true
    docToAgency := some false
    notice := some .missing
    agencyTold := some false
    thirdParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu5332
