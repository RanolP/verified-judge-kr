import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-01-17 선고 2011다83431 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2013-01-17_2011다83431.md` (sha256 `5d8bf144e1209bbe…`).
원심: 서울고등법원 2011-08-17 선고 2010나105121, precedent-kr `민사/하급심/서울고등법원_2011-08-17_2010나105121.md` (sha256 `5b8a27aefd5b02a1…`).
문장 대장: `docs/stateprop72/ledger/2011다83431.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2011Da83431

namespace I1

/-!
## 쟁점 2011다83431-1 — 보정용

법원의 결론: 잘못된 상태로 평가해 산정한 대부료 가운데 바르게 산정한 대부료를 넘는 부분은 부당이득이다
[s21] 원문: "나머지 금원은 법률상 원인이 없는 것으로서 피고들의 원고에 대한 부당이득이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: excess_rent_unjust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "국유재산인 원심판결 별지 1 목록 기재 각 부동산" -/
  f1 : w.regime = .state
  /-- [s19] 원문: "원고가 점유를 개시할 당시의 이용상태를 기준으로 한 것이 아니라 골프장으로 이용되고 있는 대부계약 갱신 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s21] 원문: "2009년 개정 국유재산법 시행령이 시행되기 전의 국유재산인 이 사건 제1부동산에 관한 대부료 부분" -/
  f3 : ∃ d, w.valuedDate = some d ∧ d < 20090731
  /-- [s19] 원문: "원고는 피고 대한민국으로부터 국유재산인 원심판결 별지 1 목록 기재 각 부동산(이하 ‘이 사건 제1부동산’이라고 한다)에 관하여 점용허가를 받고, 피고 경기도 광주시(이하 ‘피고 광주시’라고 한다)로부터 공유재산인 같은 별지 3 목록 기재 부동산(이하 ‘이 사건 제2부동산’이라고 한다)에 관하여 점용허가를 받아, 1985. 12. 9. 이 사건 제1, 2부동산 및 그 주변 토지에 관하여 골프장 사업승인을 받고 점유를 개시하여 골프장 조성공사를 한 다음, 1987. 10. 24.부터 ○○○ ○○○클럽이라는 상호로 골프장을 운영하고 있는 사실, ② 본래 도로, 구거 등으로 이용되어 오던 이 사건 제1부동산은 골프장 조성 후 1996. 7. 23.부터 1997. 5. 12. 사이에 그 지목이 체육용지로 변경되고(그 무렵 행정재산 용도폐지가 행하여진 것으로 보인다), 현재 주로 골프장 코스 및 조경지로 사용되고 있으며, 이 사건 제2부동산은 임야로서 골프장 내 원형보전지 상태로 있는 사실, ③ 이 사건 제1, 2부동산이 일반재산으로 된 후 원고는 해당 관리청인 광주시장과 국유재산법, 구 지방재정법(2005. 8. 4. 법률 제7663호로 전부 개정되기 전의 것), 공유재산관리법에 따른 대부계약을 체결하고 매년 이를 갱신하여 온 사실(국유재산인 이 사건 제1부동산은 광주시장이 피고 대한민국으로부터 그 관리·처분에 관한 사무를 위임받았다)" -/
  f4 : w.ownerChanged = some false
  /-- [s19] 원문: "여기에 일정한 사용료율을 곱하여 대부료를 산정하여 원고로부터 이를 지급받아 온 사실" -/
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
## 쟁점 2011다83431-2 — 보정용

법원의 결론: 바른 상태로 평가해 산정한 대부료를 지급받은 것이어서 부당이득이 아니다
[s23] 원문: "피고들이 법률상 원인 없이 부당한 이득을 얻은 것으로 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: proper_rent_kept, value_current_2009
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "국유재산인 원심판결 별지 1 목록 기재 각 부동산" -/
  f1 : w.regime = .state
  /-- [s19] 원문: "원고가 점유를 개시할 당시의 이용상태를 기준으로 한 것이 아니라 골프장으로 이용되고 있는 대부계약 갱신 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s23] 원문: "2009. 7. 31. 이후의 이 사건 제1부동산에 관한 대부료" -/
  f3 : ∃ d, w.valuedDate = some d ∧ 20090731 ≤ d
  /-- [s19] 원문: "여기에 일정한 사용료율을 곱하여 대부료를 산정하여 원고로부터 이를 지급받아 온 사실" -/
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

namespace I3

/-!
## 쟁점 2011다83431-3 — 보정용

법원의 결론: 잘못된 상태로 평가해 산정한 대부료 가운데 바르게 산정한 대부료를 넘는 부분은 부당이득이다
[s21] 원문: "나머지 금원은 법률상 원인이 없는 것으로서 피고들의 원고에 대한 부당이득이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: excess_rent_unjust_local
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "공유재산인 같은 별지 3 목록 기재 부동산" -/
  f1 : w.regime = .localGov
  /-- [s19] 원문: "원고가 점유를 개시할 당시의 이용상태를 기준으로 한 것이 아니라 골프장으로 이용되고 있는 대부계약 갱신 당시의 이용상태를 기준으로 하여 그 가액을 산출하고" -/
  f2 : w.valuedOn = some .altered
  /-- [s19] 원문: "피고 경기도 광주시(이하 ‘피고 광주시’라고 한다)로부터 공유재산인 같은 별지 3 목록 기재 부동산(이하 ‘이 사건 제2부동산’이라고 한다)에 관하여 점용허가를 받아, 1985. 12. 9. 이 사건 제1, 2부동산 및 그 주변 토지에 관하여 골프장 사업승인을 받고 점유를 개시하여 골프장 조성공사를 한 다음, 1987. 10. 24.부터 ○○○ ○○○클럽이라는 상호로 골프장을 운영하고 있는 사실, ② 본래 도로, 구거 등으로 이용되어 오던 이 사건 제1부동산은 골프장 조성 후 1996. 7. 23.부터 1997. 5. 12. 사이에 그 지목이 체육용지로 변경되고(그 무렵 행정재산 용도폐지가 행하여진 것으로 보인다), 현재 주로 골프장 코스 및 조경지로 사용되고 있으며, 이 사건 제2부동산은 임야로서 골프장 내 원형보전지 상태로 있는 사실, ③ 이 사건 제1, 2부동산이 일반재산으로 된 후 원고는 해당 관리청인 광주시장과 국유재산법, 구 지방재정법(2005. 8. 4. 법률 제7663호로 전부 개정되기 전의 것), 공유재산관리법에 따른 대부계약을 체결하고 매년 이를 갱신하여 온 사실(국유재산인 이 사건 제1부동산은 광주시장이 피고 대한민국으로부터 그 관리·처분에 관한 사무를 위임받았다)" -/
  f3 : w.ownerChanged = some false
  /-- [원심 서울고등법원 2011-08-17 선고 2010나105121 · a25] 원문: "2005년부터 2010년까지 피고들이 취득한 대부료 내역은 아래 표 기재와 같다"
  상급심이 수긍함: [s22] "같은 취지로 판단한 원심은 정당하고" -/
  f4 : ∃ d, w.valuedDate = some d ∧ d ≤ 20101231
  /-- [s19] 원문: "여기에 일정한 사용료율을 곱하여 대부료를 산정하여 원고로부터 이를 지급받아 온 사실" -/
  f5 : w.rentPaid = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ExcessRentUnjust w := by
  intro hs
  obtain ⟨d, hd, hle⟩ := hf.f4
  have hlt : d < 20130621 := Nat.lt_of_le_of_lt hle (by decide)
  exact ⟨hf.f5, hs, hf.f2, by simp [properCondition, hf.f1, hd, hlt, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    valuedOn := some .altered
    ownerChanged := some false
    valuedDate := some 20050101
    rentPaid := some true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20050101, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Property.StateUse.Cases.C2011Da83431
