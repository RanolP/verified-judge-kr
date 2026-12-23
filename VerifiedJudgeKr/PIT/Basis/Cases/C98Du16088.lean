import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-06-27 선고 98두16088 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-06-27_98두16088.md` (sha256 `be6a682b52f2e1ce…`).
문장 대장: `docs/pit96/ledger/98두16088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du16088

namespace I1

/-!
## 쟁점 98두16088-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "원심판결에는 실지거래가액 적용대상의 법리를 오해하여 심리를 다하지 아니한 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 대법원은 실지거래가액 적용 여부의 결론을 내지 않았다. 1996. 1. 1. 이후 결정분이어서 시행령 제166조 제4항(대통령령 제14860호)이 적용되고, 확정신고 때 허위계약서를 증빙으로 낸 것만으로는 제2호에 해당하지 않는다고 한 뒤, 원고가 조세부담을 회피할 목적으로 부정한 방법으로 취득·양도했는지를 원심이 살피지 않았다는 이유로 파기환송했다(s8). 과세관청이 쓴 기준을 직접 말하는 구절도 없다. 시행령 제166조 제4항이 적용되는 시기라는 점만 부분 증명했다(양도일이 없어 기준시가 원칙 시기는 '법률 제6051호로 개정되기 전의 것' 표기에 기댄 근사다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "개정시행령의 시행일 이후에 피고가 양도소득금액을 결정한 이 사건" -/
  f1 : ∃ d, w.assessDate = some d ∧ 19960101 ≤ d
  /-- [s7] 원문: "1995. 12. 30. 대통령령 제14860호로 개정된 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것" -/
  f2 : w.decreeAsOf = some 14860
  /-- [s7] 원문: "1995. 12. 30. 대통령령 제14860호로 개정된 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것" -/
  f3 : w.decreeBefore = some 16664
  /-- [m1] 원문: "구 소득세법(1999. 12. 28. 법률 제6051호로 개정되기 전의 것) 제96조 제1호 단서" -/
  f4 : w.lawBefore = some 6051
  /-- [s8] 원문: "이 사건 대지의 양도소득세 과세표준확정신고시 허위의 계약서를 증빙서류로 제출하여 실지거래가액을 신고하였다는 이유만으로" -/
  f5 : w.final = .actual
  /-- [s8] 원문: "이 사건 대지의 양도" -/
  f6 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lawAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraC w := by
  obtain ⟨d, hd, h1⟩ := hf.f1
  refine ⟨⟨by simp [LawHas, Has, hf.f7, hf.f4], by simp [LawLacks, Lacks, hf.f7, hf.f4], Or.inl hf.f6⟩, ?_, by simp [LawLacks, Lacks, hf.f7, hf.f4]⟩
  simp only [Dec1996, hd]
  exact h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessDate := some 19960101
    decreeAsOf := some 14860
    decreeBefore := some 16664
    lawBefore := some 6051
    final := .actual }

theorem consistent : Findings model := by
  exact ⟨⟨19960101, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du16088
