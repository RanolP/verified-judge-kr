import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2004-07-08 선고 2002두8350 (유희시설조성사업협약해지및사업시행자지정거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-07-08_2002두8350.md` (sha256 `c340b3bf57b68702…`).
문장 대장: `docs/admproc21/ledger/2002두8350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2002Du8350

namespace I1

/-!
## 쟁점 2002두8350-1 — 보정용

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어겼다
[s14] 원문: "이 사건 처분을 함에 있어 청문의 실시 등 의견진술의 기회를 부여할 필요가 없다고 단정하고 말았으니, 거기에는 청문의 실시 및 의견청취를 아니할 수 있는 경우에 관한 법리를 오해한 위법이 있다"

**미증명** (other): 순환: 구 도시계획법이 청문을 하도록 정한다는 것(w.hearingByLaw = true)은 원심과 달리 본 법령 판단이고, 성질상 불필요한 경우가 아니라는 것(¬ w.natureUseless)과 의견진술 포기가 아니라는 것(¬ w.clearlyWaived)도 다툰 결론이어서 전제로 받지 않는다. 청문을 실제로 하지 않았다고 직접 적은 사실 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 도시계획사업의 사업시행자 지정을 취소하는" -/
  f1 : w.act = .licenseRevocation
  /-- [s8] 원문: "원고에 대하여 한 사업시행자지정 거부처분" -/
  f2 : w.person = .addressee
  /-- [s8] 원문: "원고를 이 사건 도시계획사업의 사업시행자로 지정한 처분을 취소하는 처분" -/
  f3 : w.subject = .general
  /-- [s8] 원문: "피고가 2000. 6. 26. 원고에 대하여 한" -/
  f4 : w.dispDate = 20000626
  /-- [s8] 원문: "이 사건 협약서 제25조에 같은 조 제1호 소정의 사유가 발생한 경우에는 그 사유의 발생통지 및 시정기회의 부여 없이 곧바로 위 협약을 해지하고 사업시행자 지정을 취소할 수 있도록 규정하고 있어" -/
  f5 : .agreement ∈ w.grounds
  /-- [s8] 원문: "‘당해 처분의 성질상 의견청취가 곤란하거나 명백히 불필요하다고 인정될 만한 상당한 이유가 있는 경우’에 해당할 뿐 아니라" -/
  f6 : .nature ∈ w.grounds
  /-- [s8] 원문: "‘당사자가 의견진술의 기회를 포기한다는 뜻을 명백히 표시한 경우’에도 해당한다고" -/
  f7 : .waived ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w ∧ ¬ NoticeGround w .agreement := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2, fun h => h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 20000626
    grounds := [.agreement, .nature, .waived] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2002Du8350
