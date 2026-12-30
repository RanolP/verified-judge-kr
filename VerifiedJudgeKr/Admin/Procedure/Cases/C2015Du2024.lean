import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2015-09-10 선고 2015두2024 (판매업무정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-09-10_2015두2024.md` (sha256 `fc67ccbba9e4be3d…`).
문장 대장: `docs/admproc21/ledger/2015두2024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2015Du2024

namespace I1

/-!
## 쟁점 2015두2024-1 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s30] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유 주장과 같이 행정절차법 제23조 제1항이 정한 처분의 근거와 이유 제시에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (other): 순환: 원심(s28)은 처분서의 기재에 수사·현장점검, 사전통지와 청문을 더해 원고가 근거와 이유를 충분히 알 수 있었다고 보았고 이 법원이 수긍했다(s30). 그 평가(knowable)가 바로 이 쟁점의 결론이라 전제로 받지 않는다. 처분사유가 어떻게 "기재되어 있는 점"은 처분서의 문구를 옮긴 말일 뿐 원인 사실이 특정되었다는 판단이 아니고, 이유 제시가 충분한지가 다툼이므로 docFacts = true로 받지 않았다. 근거 법령을 적은 처분서라는 사실만으로, 충분히 알 수 있었다면 위법이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 처분서에 행정처분의 기준이 되는 근거 법령이 분명하게 제시되어 있는 점" -/
  f1 : w.docLaw = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.knowable → ReasonOk w := by
  intro h
  exact Or.inr ⟨Or.inl hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2015Du2024
