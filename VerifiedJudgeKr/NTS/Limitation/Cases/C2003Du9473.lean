import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2005-03-24 선고 2003두9473 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-03-24_2003두9473.md` (sha256 `be5177064fd20a58…`).
문장 대장: `docs/nts26/ledger/2003두9473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2003Du9473

namespace I1

/-!
## 쟁점 2003두9473-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s8] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: ruling_party
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에 대한 이 사건 양도소득세부과처분" -/
  f1 : w.tax = .income
  /-- [s8] 원문: "1993. 11. 10. 자 부담부증여로 인하여 성립한 이 사건 양도소득세납세의무" -/
  f2 : w.levy = .principal
  /-- [s8] 원문: "원고에 대한 이 사건 양도소득세부과처분" -/
  f3 : w.liable = .taxpayer
  /-- [s8] 원문: "피고가 2002. 4. 19.에 한 이 사건 처분" -/
  f4 : w.assessed = 20020419
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.startShift = none
  /-- [s8] 원문: "그 과세처분의 효력이 미치지 아니하는 원고에 대한 이 사건 양도소득세부과처분" -/
  f6 : w.rulingParty = false
  /-- [s8] 원문: "소외인에게 부과·고지된 증여세부과처분에 대한 심판결정" -/
  f7 : w.rulingSamePeriod = false
  /-- [s8] 원문: "1993. 11. 10. 자 부담부증여로 인하여 성립한 이 사건 양도소득세납세의무" -/
  f8 : w.regime = some .burdenedGift
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "확정신고기한은 구 소득세법 제102조 제1항이 정하는 바에 따라 1994. 5. 13.이 되고" -/
  a1 : w.filingDue = 19940513

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w ∧ ¬ RulingSpecial w := by
  have _ := hf.f7
  have _ := hf.f8
  refine ⟨⟨19940514, 5, ?_, ?_, ?_⟩, not_rulingSpecial_of_not_party w hf.f6⟩
  · exact startsOn_filing w 19940513 19940514 hf.f3 (Or.inl hf.f2) (by simp [ReturnTax, hf.f1]) hf.f5 (fun _ => hf.f9) ha.a1 (by decide)
  · exact .enumerated hf.f3 (Or.inl hf.f2) (Or.inl hf.f1) (by decide) (by decide)
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 19940513
    assessed := 20020419
    regime := some .burdenedGift }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2003Du9473
