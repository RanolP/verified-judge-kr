import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2004-06-10 선고 2003두1752 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-06-10_2003두1752.md` (sha256 `9ba5004a92647344…`).
문장 대장: `docs/nts26/ledger/2003두1752.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2003Du1752

namespace I1

/-!
## 쟁점 2003두1752-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s12] 원문: "결국 위 증액처분은 제척기간이 도과한 무효의 처분이라 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고가 양도소득세 증액처분을 한 2002. 4. 19." -/
  f1 : w.tax = .income
  /-- [s7] 원문: "망인이 납부할 1993년도 귀속 양도소득세로 630,979,610원을 다시 산출한 다음" -/
  f2 : w.levy = .principal
  /-- [s7] 원문: "2002. 4. 19. 원고들을 포함한 상속인들에게 이를 각 증액하여 부과하는 처분" -/
  f3 : w.liable = .taxpayer
  /-- [s11] 원문: "피고가 양도소득세 증액처분을 한 2002. 4. 19." -/
  f4 : w.assessed = 20020419
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.startShift = none
  /-- [s12] 원문: "위 국세심판원의 결정은 원고 2가 제기한 증여세부과처분에 대한 것으로서" -/
  f6 : w.rulingSamePeriod = false
  /-- [s11] 원문: "이 사건 부동산의 양도일(부담부 증여)은 1993. 11. 10." -/
  f7 : w.regime = some .burdenedGift
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.permitValidYear = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이에 대한 양도소득세 확정신고기한은 1994. 5. 31.이고" -/
  a1 : w.filingDue = 19940531

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w ∧ ¬ RulingSpecial w := by
  have _ := hf.f7
  refine ⟨⟨19940601, 5, ?_, ?_, ?_⟩, not_rulingSpecial_of_other_period w hf.f6⟩
  · exact startsOn_filing w 19940531 19940601 hf.f3 (Or.inl hf.f2) (by simp [ReturnTax, hf.f1]) hf.f5 (fun _ => hf.f8) ha.a1 (by decide)
  · exact .enumerated hf.f3 (Or.inl hf.f2) (Or.inl hf.f1) (by decide) (by decide)
  · rw [hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 19940531
    assessed := 20020419
    regime := some .burdenedGift }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2003Du1752
