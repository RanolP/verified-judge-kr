import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2020-08-27 선고 2017다211481 (부당이득금[공공 임대주택의 분양전환 시 법령에 따른 정당한 분양전환가격을 초과하여 지급한 분양대금에 대하여 부당이득반환을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2020-08-27_2017다211481.md` (sha256 `db31a5ac95a97d32…`).
원심: 서울고등법원 2016-12-28 선고 2015나2072413, precedent-kr `민사/하급심/서울고등법원_2016-12-28_2015나2072413.md` (sha256 `d35a62e655772698…`).
문장 대장: `docs/rent21/ledger/2017다211481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da211481

namespace I1

/-!
## 쟁점 2017다211481-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s45] 원문: "이러한 원심의 판단에는 논리나 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나 필요한 심리를 다하지 않은 위법이 있다"

**미증명** (rule_gap): 규칙은 실제 건축비(`costActual`)를 금액으로만 받고 무엇으로 증명하는지는 다루지 않는다. 법원은 실제 건축비의 금액을 정하지 않고 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 2017다211481-2 — 검증용(사후 검증)

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s64] 원문: "피고가 우선분양전환권자인 원고들로부터 지급받은 분양대금이 구 임대주택법 등 관련 법령에 따라 산정한 분양전환가격을 초과한다면 그 초과하는 범위에서 분양계약은 무효이고"

이 판결이 스스로 세운 법리로 증명함: price_after_approval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "우선분양전환권자인 원고들로부터 지급받은 분양대금" -/
  f1 : w.priorityBuyer = some true
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a57] 원문: "이 사건 아파트와 같이 임대의무기간이 5년인 공공건설임대주택의 분양전환가격은, 구 임대주택법(2012. 1. 26. 법률 제11242호로 개정되기 전의 것, 이하 같다) 제21조 제1항"
  상급심이 수긍함: [s65] "이러한 원심의 판단에 상고이유와 같이 구 임대주택법 등 관련 규정의 효력, 판례의 적용 범위, 임대주택 분양전환계약의 일부 무효에 관한 법리를 오해하거나" -/
  f2 : w.publicBuilt = some true
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a57] 원문: "이 사건 아파트와 같이 임대의무기간이 5년인 공공건설임대주택의 분양전환가격은, 구 임대주택법(2012. 1. 26. 법률 제11242호로 개정되기 전의 것, 이하 같다) 제21조 제1항"
  상급심이 수긍함: [s65] "이러한 원심의 판단에 상고이유와 같이 구 임대주택법 등 관련 규정의 효력, 판례의 적용 범위, 임대주택 분양전환계약의 일부 무효에 관한 법리를 오해하거나" -/
  f3 : w.basis = some (.cited .act2008)
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a24] 원문: "32평형84.984220.8091105.7933"
  상급심에서 파기·배척되지 않음: 원심의 기초사실(면적표)이고 대법원이 파기한 것은 건축비·감정평가금액에 관한 판단이다. 면적은 다투어지지 않았다. -/
  f4 : w.over85 = some false

theorem holding (w : World) (hf : Findings w) : Exceeds w → ExcessVoid w := by
  intro h
  exact Or.inl ⟨⟨hf.f2, hf.f4, hf.f1, Or.inl ⟨.act2008, by simp [Governs, basisLaw, hf.f3], by decide⟩⟩, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some true
    publicBuilt := some true
    basis := some (.cited .act2008)
    over85 := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017다211481-3 — 검증용(사후 검증)

법원의 결론: 분양전환가격의 택지비로 볼 금액은 그 기준에 따른 금액이다
[s74] 원문: "택지비의 해석에 관한 법리를 오해하여 판결에 영향을 미친 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: land_prepay_discount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a57] 원문: "이 사건 아파트와 같이 임대의무기간이 5년인 공공건설임대주택"
  상급심에서 파기·배척되지 않음: 대법원도 이 사건 아파트의 분양전환가격에 별표 1을 적용했고(s71·s74) 공공건설임대주택이라는 점은 상고이유로 다투어지지 않았다. -/
  f1 : w.publicBuilt = some true
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a20] 원문: "피고가 한국토지주택공사로부터 동두천시 (주소 생략) 대 42,511.7㎡(이하 ‘이 사건 대지’라 한다)를 60㎡ 이상 85㎡ 이하의 임대 공동주택용지 용도로"
  상급심에서 파기·배척되지 않음: 매수와 납부의 사실은 다투어지지 않았고(상고이유는 할인금을 뺄지였다) 대법원은 그 사실에 법리를 적용한 원심 판단을 받아들였다(s73, s74). -/
  f2 : w.land = some .supplied
  /-- [원심 서울고등법원 2016-12-28 선고 2015나2072413 · a148] 원문: "선납할인금 2,292,074,070원을 제외한 매매대금 전액 12,964,176,930원을 지급한 사실"
  상급심에서 파기·배척되지 않음: 매수와 납부의 사실은 다투어지지 않았고(상고이유는 할인금을 뺄지였다) 대법원은 그 사실에 법리를 적용한 원심 판단을 받아들였다(s73, s74). -/
  f3 : w.landPrepaid = some true

theorem holding (w : World) (hf : Findings w) : LandCostIs w .paidPrice := by
  exact ⟨hf.f1, Or.inl ⟨hf.f2, rfl⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    land := some .supplied
    landPrepaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2017다211481-4 — 검증용(사후 검증)

법원의 결론: 재평가 금액을 감정평가금액으로 써야 한다
[s81] 원문: "이러한 원심의 판단에는 분양전환가격 산정의 기초가 되는 감정평가금액에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: reappraisal_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s79] 원문: "원고들과 피고가 이의신청을 하였고 시장 등이 이의를 받아들여 대일감정원, 주식회사 대화감정평가법인이 재평가를 하였던 사실" -/
  f1 : w.reappraised = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.reappraisalUnfit → UseReappraisal w := by
  intro h
  exact ⟨hf.f1, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reappraised := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2017Da211481
