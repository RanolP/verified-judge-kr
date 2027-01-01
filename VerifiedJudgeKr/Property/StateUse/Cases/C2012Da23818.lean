import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-03-14 선고 2012다23818 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2013-03-14_2012다23818.md` (sha256 `52505b152b19cdb8…`).
문장 대장: `docs/stateprop72/ledger/2012다23818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Da23818

namespace I1

/-!
## 쟁점 2012다23818-1 — 보정용

법원의 결론: 잘못된 상태로 평가해 산정한 대부료 가운데 바르게 산정한 대부료를 넘는 부분은 부당이득이다
[s17] 원문: "나머지 금원은 법률상 원인이 없는 것으로서 위 피고들의 원고에 대한 부당이득이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: excess_rent_unjust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "국유재산인 원심판결 별지 목록 1 기재 각 토지" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "골프장으로 이용되고 있는 대부료 산정 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s17] 원문: "이 사건 제1토지에 관한 대부료 중 2009년 개정 국유재산법 시행령이 시행되기 전의 대부료 부분" -/
  f3 : ∃ d, w.valuedDate = some d ∧ d < 20090731
  /-- [s15] 원문: "원고는 피고 대한민국으로부터 국유재산인 원심판결 별지 목록 1 기재 각 토지(이하 ‘이 사건 제1토지’라고 한다)에 관하여 점용허가를 받아 골프장 조성공사를 한 다음 1970. 10. 3.부터 ‘한원컨트리클럽’이라는 상호로 골프장을 운영하고 있는 사실, ② 본래 전 또는 구거로 이용되어 오던 이 사건 제1토지는 골프장 조성 후 그 지목이 체육용지로 변경되어 현재 골프장 코스 등으로 사용되고 있는 사실, ③ 원고는 이 사건 제1토지의 관리청인 용인시장과 국유재산법에 따른 대부계약을 체결하고 이를 갱신하여 온 사실(용인시장은 피고 대한민국으로부터 이 사건 제1토지의 관리·처분에 관한 사무를 위임받았다)" -/
  f4 : w.ownerChanged = some false
  /-- [s15] 원문: "여기에 일정한 사용료율을 곱하여 원고로부터 대부료를 지급받아 온 사실" -/
  f5 : w.rentPaid = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ExcessRentUnjust w := by
  intro hs
  obtain ⟨d, hd, hlt⟩ := hf.f3
  exact ⟨hf.f5, hs, hf.f2, by simp [properCondition, hf.f1, hd, hf.f4, Nat.not_le.mpr hlt]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedOn := some .altered
    valuedDate := some 20090730
    ownerChanged := some false
    rentPaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다23818-2 — 보정용

법원의 결론: 바른 상태로 평가해 산정한 대부료를 지급받은 것이어서 부당이득이 아니다
[s19] 원문: "위 피고들이 법률상 원인 없이 부당한 이득을 얻은 것으로 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: proper_rent_kept
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "국유재산인 원심판결 별지 목록 1 기재 각 토지" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "골프장으로 이용되고 있는 대부료 산정 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s19] 원문: "2009. 7. 31. 이후의 이 사건 제1토지에 관한 대부료" -/
  f3 : ∃ d, w.valuedDate = some d ∧ 20090731 ≤ d
  /-- [s15] 원문: "여기에 일정한 사용료율을 곱하여 원고로부터 대부료를 지급받아 온 사실" -/
  f4 : w.rentPaid = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → RentRightful w := by
  intro hs
  obtain ⟨d, hd, hge⟩ := hf.f3
  exact ⟨hf.f4, hs, .altered, hf.f2, by simp [properCondition, hf.f1, hd, hge]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valuedOn := some .altered
    valuedDate := some 20090731
    rentPaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2012Da23818
