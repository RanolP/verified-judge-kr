import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2001-10-12 선고 2000다59081 (근저당권설정등기말소)

원문: precedent-kr `민사/대법원/대법원_2001-10-12_2000다59081.md` (sha256 `9dbd1fcdf1848cb7…`).
문장 대장: `docs/mort360/ledger/2000다59081.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2000Da59081

namespace I1

/-!
## 쟁점 2000다59081-1 — 보정용

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s11] 원문: "채무자 겸 이 사건 근저당권설정자인 원고로 하여금 피고에 대한 채권최고액을 초과한 채권 전액을 변제할 것을 조건으로 하여, 피고에게 이 사건 근저당권설정등기의 말소를 명한 조치는 정당하고"

**미증명** (no_facts): 원고가 최고액이나 그 밖의 금액을 변제·공탁했다는 사실이 판결문에 없다(원고가 갚을 것을 조건으로 말소를 명했을 뿐이다). 변제 범위(paid)와 채무액·최고액의 숫자가 없어 변제가 모자란다는 것을 끌어낼 수 없다. 채무자 겸 설정자가 최고액 제한을 주장할 수 없다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "채무자 겸 이 사건 근저당권설정자인 원고" -/
  f1 : w.party = some .debtorSettlor
  /-- [s11] 원문: "채권최고액을 초과한 채권 전액" -/
  f2 : w.overMax = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OverMax w ∧ ¬ ∃ p, w.party = some p ∧ LimitedToMax p := by
  refine ⟨Or.inl hf.f2, ?_⟩
  rintro ⟨p, hp, hl⟩
  rw [hf.f1] at hp
  cases hp
  exact hl

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .debtorSettlor
    overMax := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2000Da59081
