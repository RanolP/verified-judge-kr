import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1996-12-23 선고 95누18567 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-23_95누18567.md` (sha256 `c036b1ca1ed609a1…`).
문장 대장: `docs/pit96/ledger/95누18567.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C95Nu18567

namespace I1

/-!
## 쟁점 95누18567-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "앞서 본 바와 같이 실지거래가액에 의하여 양도소득세의 과세표준을 산정하여야 할 사안임이 명백하며"

**미증명** (rule_gap): 법원은 취득 후 1년 이내 양도(국세청훈령 제980호 제72조 제3항 제5호)이므로 신고가 없어도 사실심 변론종결 때까지 낸 자료로 실지거래가액 적용을 구할 수 있다고 했다. 규칙의 Unlawful w는 기준시가 과세를 위법하게 하는 거래 사유를 제1호(PublicGround)로만 두어 제2호(국세청장 지정 거래)를 납세자가 내세우는 경우를 담지 않는다(rules_notes.md '규칙에 없는 것'). 또한 과세관청이 기준시가로 처분했다는 구절이 없고(원심이 기준시가에 의해야 한다고 했다는 구절뿐), 원고가 낸 실지거래가액 자료는 원심이 판단하지 않아 실지거래가액이 인정되지 않았다. 구 시행령 제170조 제4항 제2호의 거래 유형 해당만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 이 사건 부동산 취득일이 1988. 9. 2.이고, 양도일이 1988. 9. 25.임은 당사자 사이에 다툼이 없으므로" -/
  f1 : w.acqDate = some 19880902
  /-- [s9] 원문: "원고의 이 사건 부동산 취득일이 1988. 9. 2.이고, 양도일이 1988. 9. 25.임은 당사자 사이에 다툼이 없으므로" -/
  f2 : w.transferDate = some 19880925
  /-- [s9] 원문: "이 사건 부동산 취득일" -/
  f3 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법시행령(1989. 8. 1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제2호" -/
  f4 : w.decreeBefore = some 12767
  /-- [m1] 원문: "구 소득세법(1990. 12. 31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4281
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DealKind w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f6, hf.f4]⟩
  exact ⟨hB, .directiveOneYear hB (by simp [DecLacks, Lacks, hf.f2]) ⟨19880925, hf.f2, by decide⟩ hf.f3
    ⟨19880902, 19880925, hf.f1, hf.f2, by decide, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19880902
    transferDate := some 19880925
    decreeBefore := some 12767
    lawBefore := some 4281 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C95Nu18567
