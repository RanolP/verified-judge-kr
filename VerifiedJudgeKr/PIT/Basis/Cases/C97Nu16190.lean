import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1999-02-12 선고 97누16190 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-12_97누16190.md` (sha256 `671d12044e99d468…`).
문장 대장: `docs/pit96/ledger/97누16190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C97Nu16190

namespace I2

/-!
## 쟁점 97누16190-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "원심으로서는 이 사건 부동산의 양도가 피고 주장과 같은 저가양도에 해당되는지 여부에 관하여 심리·판단하여 이에 해당되는 경우에는 양도가액을 시가에 의하여 계산하여야 할 것인데도 이러한 조치를 취하지 아니한 것은"

**미증명** (court_undetermined): 대법원은 세액 한도가 되는 실지 양도차익을 계산할 때 부당행위계산부인 규정이 적용된다고 하면서, 저가양도 해당 여부를 심리하지 않았다는 이유와 가산세를 한도 비교에 넣었다는 이유, 1991년도 개별공시지가의 위법 여부를 판단하지 않았다는 이유로 파기환송했다. 세액이 한도를 넘는지는 결론을 내지 않았다. 가산세를 뺀 세액(w.standardTax)도 판결문에 없다. 기준시가 원칙 시기이고 신고가 없으며 실지거래가액이 모두 확인된다는 점을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 양도시기인 1992. 4. 11." -/
  f1 : w.transferDate = some 19920411
  /-- [s12] 원문: "이 사건 토지의 양도는 1992년도에 이루어졌다고 하더라도" -/
  f2 : w.asset = .realty
  /-- [s10] 원문: "원심이 이 사건 부동산의 실지양도가액을 금 51,800,000원으로 인정한 것은 정당하고" -/
  f3 : w.transferPrice = some 51800000
  /-- [s8] 원문: "원고는 1988. 10. 19. 이 사건 부동산을 대금 38,000,000원에 매수한 후" -/
  f4 : w.acqPrice = some 38000000
  /-- [s8] 원문: "기준시가에 의하여 계산한 양도차익으로 세액을 산정하고" -/
  f5 : w.assessed = .standard
  /-- [s8] 원문: "1994. 4. 16. 원고에게 양도소득세 금 34,386,090원을 부과한 사실" -/
  f6 : w.assessDate = some 19940416
  /-- [s8] 원문: "원고가 이 사건 부동산 양도에 대하여 위와 같은 신고를 하지 아니한 이상" -/
  f7 : w.prelim = .none
  /-- [s8] 원문: "원고가 이 사건 부동산 양도에 대하여 위와 같은 신고를 하지 아니한 이상" -/
  f8 : w.final = .none
  /-- [s8] 원문: "매제인 소외인으로부터 금 35,000,000원을 이자 월 2푼으로 정하여 차용하였다가 1992. 4. 11. 위 차용금 35,000,000원과 2년분의 미지급 이자 금 16,800,000원의 대물변제로 이 사건 부동산을 양도한 사실" -/
  f9 : w.transferredTo = .individual
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호" -/
  f10 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1992. 12. 31. 대통령령 제13802호로 개정되기 전의 것) 제170조 제8항" -/
  f11 : w.decreeBefore = some 13802

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ NoFiling w ∧ Found w ∧ ¬ PublicGround w ∧ (w.docsByFinalDeadline = false → Lawful w) := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, hf.f6]⟩
  have hP : ¬ PublicGround w := not_public_of_date w 19920411 hf.f1 (by decide)
  refine ⟨hB, ⟨hf.f7, hf.f8⟩, ⟨⟨_, hf.f3⟩, ⟨_, hf.f4⟩⟩, hP, fun hd => ?_⟩
  simp only [Lawful, hf.f5]
  exact Or.inl ⟨hS, not_filing_of_unfiled w (by simp [hf.f7]) (by simp [hf.f8]) hd,
    not_binds w (fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1] at h2) (Or.inl (by simp [DecLacks, Lacks, hf.f1]))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19920411
    transferPrice := some 51800000
    acqPrice := some 38000000
    assessDate := some 19940416
    lawBefore := some 4803
    decreeBefore := some 13802 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C97Nu16190
