import VerifiedJudgeKr.Basic

/-!
# 부가가치세 면세 (구 부가가치세법 제12조, 2013. 7. 1.부터 제26조·제27조) — 명제 규칙

조문 원문은 싣지 않는다. 참조는 `data/statutes/부가가치세법/`과 `docs/vat26/rules.json`에,
설계 이유와 다루지 못한 것은 `docs/vat26/rules_notes.md`에 있다.

* `World`의 값 필드는 판결문의 인정사실 구절이 직접 말하는 원자 사실이다.
* `World`의 `Prop` 필드는 원자 사실로 풀지 못한 평가적 요소이고 `Assessments`에서만 쓴다.
* 면세 사유(호)마다 `...Exempt` 명제를 두고 `Exempt`는 그 논리합이다.
  `¬ ...Exempt`를 끌어낸 증명은 그 사유 하나만 부정한다(`rules.json`의 `weak_goals`).
* 판례 법리에서 온 요건은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.
-/

namespace VJK.VAT.Exempt

/-! ## 원자 사실의 어휘 -/

/-- 공급자가 실제로 한 일(사실). 어느 호에 해당하는지는 아래 규칙이 정한다. -/
inductive Activity
  /-- 대가를 받고 일정 기간 숙박할 방을 빌려주었다. -/
  | roomRental
  /-- 시설에 들어오게 하였다(입장). -/
  | admission
  /-- 여객을 실어 날랐다. -/
  | passengerTransport
  /-- 보험계약을 인수하였다. -/
  | insuranceUnderwriting
  /-- 보험계약이나 보험사고를 조사하였다. -/
  | insuranceInvestigation
  /-- 예금을 받거나 자금을 대출하거나 환업무를 하였다. -/
  | coreBanking
  /-- 그 밖. -/
  | other
  deriving Repr, DecidableEq

structure World where
  /-- 공급자가 한 일. -/
  activity : Activity := .other
  /-- 이 공급이 딸렸다고 하는 주된 재화·용역도 이 공급자가 공급한다. -/
  suppliesMain : Bool := false
  /-- [평가] 거래 관행상 주된 거래에 통상적으로 부수하여 공급된다. -/
  customarilyIncidental : Prop := False
  /-- [평가] 주된 거래에 필수적으로 부수하여 공급된다. -/
  necessarilyIncidental : Prop := False
  /-- [평가] 주된 사업에 부수하여 우연히 또는 일시적으로 생기거나 주산물의 생산에 필수적으로 생긴다. -/
  byproductOfMain : Prop := False
  /-- 여객선에 자동차도 싣는다. -/
  carriesVehicles : Bool := false
  /-- 선박의 차량 탑재구역이 구분되어 일반 승객의 출입이 제한된다. `none`은 판결문에 없음. -/
  vehicleDeckRestricted : Option Bool := none
  /-- 비교적 원거리를 운항한다. `none`은 판결문에 없음. -/
  longDistance : Option Bool := none

def World.base : World := {}

/-! ## 법 제12조 제1항 제6호: 여객운송용역 -/

/-- [법리] 시행령 제31조의 '자동차운송겸용여객선': 차량 탑재구역이 구분되어 승객 출입이 제한되고
원거리를 운항하는 카페리선 형태. 시행령의 다른 제외 대상(항공기·고속버스 등)은 옮기지 않았다. -/
def CarFerry (w : World) : Prop :=
  w.carriesVehicles = true ∧ w.vehicleDeckRestricted = some true ∧ w.longDistance = some true

def TransportExempt (w : World) : Prop := w.activity = .passengerTransport ∧ ¬ CarFerry w

/-! ## 법 제12조 제1항 제10호: 금융·보험용역 -/

/-- [법리] 면세 금융·보험업은 본질적 요소가 있는 본래의 업무를 말한다. 조사 같은 관련 업무는 들지 않는다. -/
def CoreFinance (w : World) : Prop := w.activity = .insuranceUnderwriting ∨ w.activity = .coreBanking

/-! ## 법 제12조 제1항 제15호: 도서관 등 입장 -/

/-- 입장용역이어야 한다. 시설 종류 요건은 `rules_notes.md` 참조. -/
def AdmissionService (w : World) : Prop := w.activity = .admission

/-! ## 법 제12조 제3항(2013. 7. 1.부터 제14조·제26조 제2항): 부수 재화·용역 -/

/-- [법리] 주된 면세 재화·용역을 공급하는 사업자 자신의 거래에 한한다.
시행령 제3조의 통상 부수·우발적 부수·부산물과 법 제12조 제3항의 필수적 부수를 함께 적는다. -/
def Incidental (w : World) : Prop :=
  w.suppliesMain = true ∧ (w.necessarilyIncidental ∨ w.customarilyIncidental ∨ w.byproductOfMain)

/-! ## 면세 -/

/-- 제1항 각 호 가운데 옮긴 것. -/
def MainExempt (w : World) : Prop := TransportExempt w ∨ CoreFinance w

/-- 부수 재화·용역으로서의 면세. 주된 공급이 면세여야 한다. -/
def IncidentalExempt (w : World) : Prop := Incidental w ∧ MainExempt w

def Exempt (w : World) : Prop := MainExempt w ∨ IncidentalExempt w

end VJK.VAT.Exempt
