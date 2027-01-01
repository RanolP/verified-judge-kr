import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-07-25 선고 2013두1812 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-25_2013두1812.md` (sha256 `cfcdd79914162d80…`).
문장 대장: `docs/pit104/ledger/2013두1812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2013Du1812

namespace I1

/-!
## 쟁점 2013두1812-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s26] 원문: "원심의 이러한 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: broker_classed_as_retail
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 주식이 중소기업의 주식 등에 해당하지 아니한다는 전제에서 위 세율보다 높은 다른 세율을 적용하여 한 이 사건 처분" -/
  f1 : w.applied = .shareGeneral
  /-- [s14] 원문: "2007. 7. 9. 소외 1 회사의 보통주 83,198주(이하 ‘이 사건 주식’이라고 한다)를 549,610,520원에 양도하였다" -/
  f2 : w.transferDate = some 20070709
  /-- [s18] 원문: "주로 판매자와 소비자 사이의 소매를 중개하고 판매자로부터 일정액의 수수료를 받고 있는데" -/
  f3 : w.onlineRetailBroker = some true
  /-- [s19] 원문: "상시 근로자는 2006년 132명" -/
  f4 : w.staffPrior = some 132

theorem holding (w : World) (hf : Findings w) : w.smeOtherBar ≠ some true → ¬ Applies w := by
  intro hb
  rw [applies_shareGeneral hf.f1]
  exact not_shareGeneral_of_smeShare w (Or.inr (Or.inl ⟨hf.f3, ⟨132, hf.f4, by decide⟩, by simp [Since, hf.f2], by simp [Until, hf.f2], hb⟩)) (by simp [Before, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .shareGeneral
    transferDate := some 20070709
    onlineRetailBroker := some true
    staffPrior := some 132 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2013Du1812
