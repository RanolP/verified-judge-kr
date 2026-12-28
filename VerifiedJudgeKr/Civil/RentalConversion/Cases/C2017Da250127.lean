import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2018-06-28 선고 2017다250127 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2018-06-28_2017다250127.md` (sha256 `b076fe5dcf04e87d…`).
문장 대장: `docs/rent21/ledger/2017다250127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da250127

namespace I1

/-!
## 쟁점 2017다250127-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s21] 원문: "구 임대주택법 제21조 제1항에 따라 우선분양전환권을 가지는 임차인에 해당하지 아니하므로"

**미증명** (no_facts): 거주하지 않은 사실로 제1호·제2호와 2008. 6. 22. 뒤의 선착순 경로는 부정된다. 그러나 규칙은 임대사업자가 2008. 6. 22. 전에 분양전환계획서를 냈으면(oldPlanFiled) 2005년 법을 적용하고, 그 법의 선착순 경로에는 거주 요건이 없다. 그런 계획서가 없었다는 구절도, 피고의 입주 경로를 말하는 구절도 없다. 판결은 구 임대주택법 제21조를 적용했지만 날짜가 있으면 규칙은 적용 조문(citedLaw)을 보지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 아파트는 국민주택기금의 자금을 지원받아 건설된 건설임대주택으로" -/
  f1 : w.publicBuilt = some true
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f2 : w.convDate = some 20151112
  /-- [s17] 원문: "피고는 제3자에게 이 사건 아파트를 전대한 후 2014. 12. 3.에 비로소 이 사건 아파트에 주민등록을 하고 입주하는 등" -/
  f3 : w.resided = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.oldPlanFiled ≠ some true → ¬ HomelessTrack w := by
  rintro ho ⟨L, hL, -, -, hc | hd | hf⟩
  · have := hc.1; simp [hf.f3] at this
  · have := hd.1; simp [hf.f3] at this
  · rename_i hx
    have hr : L = .act2008 ∨ L = .pub2021 := by
      unfold Governs at hL
      split at hL
      · exact Or.inr hL
      · simp [hx.f2, lawAt, ho] at hL
        exact Or.inl hL
    rcases hr with h | h <;> subst h <;> simp [FirstComeOk, hx.f3] at hf

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    convDate := some 20151112
    resided := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다250127-2 — 검증용(사후 검증)

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s22] 원문: "피고는 원고에 대하여 구 임대주택법에서 정한 분양전환가격 산정기준의 준수를 요구할 수 없다는 이유로"

**미증명** (no_facts): 우선분양이 아닌 일반분양계약으로 샀고 승인 이틀 뒤의 매각이라 옛 법에서는 가격 규율을 받지 않는다. 그러나 규칙은 2021. 3. 23.까지 분양전환이 완료되지 않은 주택(pending2021)이면 제3자 매각에도 가격을 규율한다. 2015년에 계약했다는 구절은 있으나 분양전환이 완료됐다고 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f1 : w.convDate = some 20151112
  /-- [s19] 원문: "피고가 우선분양전환권이 있는 임차인이 아니라는 이유로 2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f2 : w.priorityBuyer = some false
  /-- [s19] 원문: "원고는 2015. 11. 10. 이 사건 아파트에 관하여 관할관청으로부터 분양전환승인을 받은 다음" -/
  f3 : w.approvalDate = some 20151110
  /-- [s19] 원문: "2015. 11. 12. 피고와 사이에 분양대금을 9,900만 원으로 하여 이 사건 아파트에 관한 일반분양계약을 체결하였다" -/
  f4 : w.saleDate = some 20151112

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pending2021 ≠ some true → ¬ PriceRegulated w := by
  rintro hp (hc | ⟨-, -, ⟨hg, hl⟩ | hg⟩)
  · have := hc.2.2.1; simp [hf.f2] at this
  · refine not_lapsed_of_early w hg hf.f3 hf.f4 ?_ hl
    intro n hn
    have hn' : (20151110 : Nat) ≤ n := hn
    show (20151112 : Nat) ≤ (n / 10000 + (n / 100 % 100 - 1 + 6) / 12) * 10000 + ((n / 100 % 100 - 1 + 6) % 12 + 1) * 100 + n % 100
    clear hn hl hg
    omega
  · by_cases ho : w.oldPlanFiled = some true <;>
      simp [Governs, hf.f1, hp, lawAt, ho] at hg

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convDate := some 20151112
    priorityBuyer := some false
    approvalDate := some 20151110
    saleDate := some 20151112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da250127
