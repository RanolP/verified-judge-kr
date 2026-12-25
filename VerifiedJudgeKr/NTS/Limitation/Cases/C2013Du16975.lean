import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-07-09 선고 2013두16975 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-07-09_2013두16975.md` (sha256 `9fd965550b204a65…`).
문장 대장: `docs/nts26/ledger/2013두16975.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du16975

namespace I1

/-!
## 쟁점 2013두16975-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s12] 원문: "이 사건 처분은 국세부과의 제척기간이 도과된 후에 이루어진 과세처분으로서 무효라고 보아야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에게 2002년 귀속 양도소득세 35,287,490원을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .income
  /-- [s8] 원문: "2002년 귀속 양도소득세 35,287,490원을 부과하는 이 사건 처분" -/
  f2 : w.levy = .principal
  /-- [s8] 원문: "원고가 2002. 8. 27. 소외인에게 이 사건 토지 등을 양도한 후" -/
  f3 : w.liable = .taxpayer
  /-- [s11] 원문: "5년이 경과한 2011. 6. 3.에 이루어졌고" -/
  f4 : w.assessed = 20110603
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 처분은 그 부과제척기간의 기산일인 2003. 6. 1.부터" -/
  a1 : StartsOn w 20030601
  /-- [s11] 원문: "특별히 부과제척기간을 연장할 만한 사유도 없다" -/
  a2 : ¬ FraudEvasion w
  /-- [s11] 원문: "특별히 부과제척기간을 연장할 만한 사유도 없다" -/
  a3 : ¬ NonFiling w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  refine ⟨20030601, 5, ha.a1, ?_, ?_⟩
  · refine .base hf.f3 (Or.inl hf.f2) ?_ (by decide) ?_ ?_ ha.a3 (Or.inr hf.f6)
    · simp [IG, hf.f1]
    · simp [Plain, hf.f5]
    · exact fun h => h.elim ha.a2 (not_disposedLong_of_none w hf.f6)
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20110603
    filingDue := 20030531 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_, ?_, ?_⟩⟩
  · exact startsOn_filing model 20030531 20030601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl (fun _ => rfl) rfl (by decide)
  · exact fun h => h.1
  · exact not_nonFiling_of_filed model rfl

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du16975
