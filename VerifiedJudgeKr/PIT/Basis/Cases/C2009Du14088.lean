import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2011-05-26 선고 2009두14088 (양도 소득세 과세 표준 과세액의 경정)

원문: precedent-kr `세무/대법원/대법원_2011-05-26_2009두14088.md` (sha256 `eecb8a856f8fc382…`).
문장 대장: `docs/pit96/ledger/2009두14088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2009Du14088

namespace I1

/-!
## 쟁점 2009두14088-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s24] 원문: "이 사건 양도가 이 사건 과세특례규정의 적용대상이 아니라고 할 것임에도"

**미증명** (rule_gap): 쟁점은 구 조세특례제한법 제85조 제5호의 과세특례(정비사업 시행자에게 양도하면 기준시가에 의할 수 있다)가 사업시행인가 전의 양도에 적용되는지이고, 법원은 적용되지 않는다고 했다. 규칙에는 조세특례제한법 특례가 없다(rules_notes.md "규칙에 없는 것"). 처분도 양도차익 결정이 아니라 경정청구 거부여서 과세관청이 쓴 기준(assessed)으로 옮길 구절이 없다. 인정사실만으로 Lawful w를 세우면 특례 요건(사업시행인가 시점)과 무관하게 성립하므로 이 판결의 판단을 옮긴 것이 되지 않는다. 2006년 양도분이고 지정지역 사유(법 제96조 제2항 제7호)에 해당하며 실지거래가액으로 신고했다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2006. 12. 7. 그 잔대금을 지급받음으로써 이 사건 각 토지를 양도" -/
  f1 : w.transferDate = some 20061207
  /-- [s22] 원문: "이 사건 각 토지를 양도" -/
  f2 : w.asset = .realty
  /-- [s22] 원문: "소외 주식회사 메이저디벨로프먼트(이하 ‘소외 회사’라 한다)에 이를 매도하기로 하고" -/
  f3 : w.transferredTo = .corporation
  /-- [s23] 원문: "제104조의2 제1항의 규정에 의한 지정지역으로 지정된 후, 이 사건 각 토지가 속한 마포구 합정1구역" -/
  f4 : w.inDesignatedArea = true
  /-- [s23] 원문: "이 사건 양도에 관하여 원고는 실지거래가액에 의한 양도소득세를 신고·납부하였다가" -/
  f5 : w.prelim = .actual ∨ w.final = .actual
  /-- [m4] 원문: "구 소득세법(2008. 2. 29. 법률 제8852호로 개정되기 전의 것)" -/
  f6 : w.lawBefore = some 8852

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraD w ∧ DealKind w ∧ FiledActual w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hD : EraD w := ⟨hS, by simp [LawHas, Has, hf.f1]⟩
  exact ⟨hD, .designatedArea hD (by simp [LawHas, Has, hf.f1]) hf.f4, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20061207
    transferredTo := .corporation
    inDesignatedArea := true
    prelim := .actual
    lawBefore := some 8852 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2009Du14088
