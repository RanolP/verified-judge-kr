import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1998-02-10 선고 97누2771 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-10_97누2771.md` (sha256 `22907bd797361d0d…`).
문장 대장: `docs/pit96/ledger/97누2771.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C97Nu2771

namespace I1

/-!
## 쟁점 97누2771-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의한 양도차액을 산정한 피고의 조치를 적법하다고 한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고가 1985. 1. 15. 취득한 이 사건 토지를 1992. 10. 2. 양도하고" -/
  f1 : w.transferDate = some 19921002
  /-- [s20] 원문: "원고가 1985. 1. 15. 취득한 이 사건 토지" -/
  f2 : w.asset = .realty
  /-- [s20] 원문: "원고가 1985. 1. 15. 취득한 이 사건 토지를 1992. 10. 2. 양도하고" -/
  f3 : w.acqDate = some 19850115
  /-- [s9] 원문: "기준시가에 의한 양도차액을 산정한 피고의 조치" -/
  f4 : w.assessed = .standard
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f6 : w.decreeBefore = some 14083

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "과세표준확정신고시 제출된 증빙서류에 의하면, 취득당시의 실지거래가액을 확인할 수 없다" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  simp only [Lawful, hf.f4]
  exact Or.inl ⟨hS, not_filing_of_not_confirmed w (fun hD => by have := hD.2; simp [LawHas, Has, hf.f1] at this) ha.a1,
    not_public_of_date w 19921002 hf.f1 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19921002
    acqDate := some 19850115
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C97Nu2771
