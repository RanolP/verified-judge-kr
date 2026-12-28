import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2017-12-28 선고 2014다49074 (임금)

원문: precedent-kr `민사/대법원/대법원_2017-12-28_2014다49074.md` (sha256 `45db3d814548ac95…`).
원심: 부산고등법원 2014-06-26 선고 2013나2422, precedent-kr `민사/하급심/부산고등법원_2014-06-26_2013나2422.md` (sha256 `9aa000e9e3ca790c…`).
문장 대장: `docs/minwage6/ledger/2014다49074.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2014Da49074

namespace I1

/-!
## 쟁점 2014다49074-1 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s11] 원문: "최저임금의 적용을 위한 비교대상 임금에 산입되지 않는다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "야간근로 또는 일정 시간 이상의 근로를 전제로 지급하는 수당들" -/
  f1 : w.item = some ⟨.overtime, none, none⟩
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a46] 원문: "나머지 원고들을 비롯한 택시운전 기사들에게"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f2 : w.taxi = some true
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a21] 원문: "시지역은 2010. 7. 1.부터 시행되는 것인데, 이러한 법률개정 내용과 시행시기가 알려진 상태에서 이 사건 단체협약이 체결되었으므로"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f3 : w.region = some .city
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a14] 원문: "2010년 7월부터 2011년 10월까지"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f4 : w.workFrom = some 20100701

theorem holding (w : World) (hf : Findings w) : ItemExcluded w := by
  exact ⟨_, hf.f1, Or.inl ⟨⟨hf.f2, _, _, hf.f3, hf.f4, by decide⟩, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.overtime, none, none⟩
    taxi := some true
    region := some .city
    workFrom := some 20100701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다49074-2 — 보정용

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s8] 원문: "신의칙에 반하거나 권리남용에 해당하여 부당하다고 할 수 없고"

**미증명** (other): 순환: 신의칙 위반·권리남용인지가 다툰 점이고 그 평가를 전제로 받으면 결론을 되풀이한다. 규칙에도 신의칙의 어휘와 목표(claimAllowed)가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a46] 원문: "나머지 원고들을 비롯한 택시운전 기사들에게"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f1 : w.taxi = some true
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a21] 원문: "시지역은 2010. 7. 1.부터 시행되는 것인데, 이러한 법률개정 내용과 시행시기가 알려진 상태에서 이 사건 단체협약이 체결되었으므로"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f2 : w.region = some .city
  /-- [원심 부산고등법원 2014-06-26 선고 2013나2422 · a14] 원문: "2010년 7월부터 2011년 10월까지"
  상급심에서 파기·배척되지 않음: 상고이유 제3점은 연장·야간근로수당의 산입 여부만 다투었다. 직종·사업장 지역·근무 기간은 다투어지지 않았고 이 법원의 파기 이유(통상임금 산정, 상여금의 평균임금 해석)와 관계없다. -/
  f3 : w.workFrom = some 20100701

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    workFrom := some 20100701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2014Da49074
