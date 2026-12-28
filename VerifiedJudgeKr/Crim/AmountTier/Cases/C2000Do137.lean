import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2000-04-25 선고 2000도137 (특정경제범죄가중처벌등에관한법률위반(사기)·사기)

원문: precedent-kr `형사/대법원/대법원_2000-04-25_2000도137.md` (sha256 `9a64ba52ae93f63a…`).
문장 대장: `docs/agg3/ledger/2000도137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2000Do137

namespace I1

/-!
## 쟁점 2000도137-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심은 위에서 본 특별한 사정에 의한 심리도 없이 이 사건 근저당권의 채권 최고액 합계 상당액을 곧바로 피해자 공소외인에 대한 이 사건 사기 범행으로 인한 피고인의 이득액이라고 단정하고 말았으니"

**미증명** (court_undetermined): 대법원은 이득액이 "원칙적으로" 3억 7,900만 원이어서 5억 원에 못 미친다고 하면서도, 선순위 근저당권의 실제 피담보채권액을 기준으로 볼 특별한 사정의 심리가 없었다는 이유로 파기환송했다. 공제할 선순위 부담이 정해지지 않아 결론은 환송심에 남았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정경제범죄가중처벌등에관한법률 제3조를 적용하기 위한" -/
  f1 : w.law = .property
  /-- [s12] 원문: "피해자 공소외인에 대한 이 사건 사기범행" -/
  f2 : w.base = some .fraud
  /-- [s12] 원문: "이 사건 부동산에 대한 감정가격이 925,000,000원인 사실이 인정되고" -/
  f3 : ∃ p c, w.acts = [⟨.mortgage 925000000 p c, .self, none, none, none⟩]
  /-- [s11] 원문: "위 각 채권 최고액 합계 700,000,000원" -/
  f4 : ∃ m p, w.acts = [⟨.mortgage m p 700000000, .self, none, none, none⟩]
  /-- [s10] 원문: "같은 해 12월 17일 서울 강서구 (주소 2 생략) 소재 주식회사 승지주류 사무실에서" -/
  f5 : w.startedOn = some 19961217
  /-- [s10] 원문: "같은 달 24일 근저당권자 오비맥주 주식회사, 채무자 주식회사 승지주류, 채권 최고액 500,000,000원으로 된 근저당권설정등기와" -/
  f6 : w.endedOn = some 19961224
  /-- [s4] 원문: "서울고법 1999. 12. 21. 선고 99노2681 판결" -/
  f7 : w.lowerOn = some 19991221

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ p, sumActs w.acts = max 0 (min (925000000 - p) 700000000) ∧ (p = 546000000 → sumActs w.acts = 379000000 ∧ Applies w 379000000 none) := by
  obtain ⟨p, c, h3⟩ := hf.f3
  obtain ⟨m, q, h4⟩ := hf.f4
  rw [h3] at h4
  simp at h4
  obtain ⟨_, _, hc⟩ := h4
  refine ⟨p, by simp [h3, sumActs, Gain.value, hc], fun hp => ⟨by simp only [h3, hc, hp]; decide, ?_⟩⟩
  simp only [Applies, hf.f1, hf.f6, hf.f7]
  exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.mortgage 925000000 546000000 700000000, .self, none, none, none⟩]
    startedOn := some 19961217
    endedOn := some 19961224
    lowerOn := some 19991221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2000Do137
