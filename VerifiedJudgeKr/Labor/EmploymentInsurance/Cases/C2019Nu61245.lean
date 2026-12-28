import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울고등법원 None 선고 2019누61245 (직장어린이집 지원금 지원 결정 취소 및 지원금 반환 조치 처분 취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_0000-00-00_2019누61245.md` (sha256 `6d77b783a4f32909…`).
문장 대장: `docs/empins70/ledger/2019누61245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2019Nu61245

namespace I1

/-!
## 쟁점 2019누61245-1 — 검증용(사후 검증)

법원의 결론: 처분(부지급·불인정·제한·반환·추가징수, 반환청구)이 적법하다(이유 있다)
[s48] 원문: "원고의 청구는 이유 없어 이를 모두 기각할 것인바, 제1심 판결은 이와 결론을 같이 하여 정당하므로"

**미증명** (vocab_gap): 순환: 부정한 방법인지는 모니터링요원이 실제로 고용된 근로자(피보험자)인지에 달려 있고 원고가 바로 그 점을 다툰다. 지원요건을 못 갖췄다는 것(reqFact·eligible)과 거짓으로 신고했다는 것(act)은 모두 "실질적인 근로를 제공하지 않으면서 근로관계를 위장해 취득신고한 것에 불과하다"는 법원의 결론에서만 나온다. 이 판결문이 더한 구체적 사실(근로계약서 작성일 불일치, 등하원 때 서류 작성 등)도 근로자성을 부정하는 간접사실이어서 옮길 어휘가 없다. 자녀 비율(4분의 1) 미달에 해당하는 ReqFact도 없어 .other와 ¬eligible로 받을 수밖에 없는데 그것이 다툰 점의 답이다.  신뢰보호·이유제시 하자·재량권 남용을 배척한 판단도 다툰 점의 결론이라 전제로 받지 않았고, excusable은 판결이 말하지 않아 Overridden의 부정도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "원고가 2015년, 2017년 보조금을 지급받았다" -/
  f1 : w.program = .subsidy
  /-- [s13] 원문: "이 사건 각 처분은 원고에 대하여 부정수급액을 반환하고" -/
  f2 : w.measure = .refundFraud
  /-- [s44] 원문: "원고가 취소대상 기간 동안 지급받은 지원금의 액수" -/
  f3 : w.recipient = some .self
  /-- [s16] 원문: "487,922,000원(이 사건 제1처분 반환액 386,073,000원 + 이 사건 제2처분 반환액 101,849,000원)" -/
  f4 : w.ordered = some 487922000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Mandatory w := by
  refine ⟨?_, ?_⟩
  · simp [Addressee, hf.f3]
  · simp only [Mandatory, hf.f2]
    exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    ordered := some 487922000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2019Nu61245
