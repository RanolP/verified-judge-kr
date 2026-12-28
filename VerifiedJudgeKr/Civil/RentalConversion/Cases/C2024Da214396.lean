import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2024-07-11 선고 2024다214396 (소유권이전등기말소등기청구의소[「민간임대주택에 관한 특별법」 부칙(2015. 8. 28.) 제6조의 경과규정에 대한 해석이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2024다214396.md` (sha256 `2c8875ab5775fbb0…`).
문장 대장: `docs/rent21/ledger/2024다214396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2024Da214396

namespace I1

/-!
## 쟁점 2024다214396-1 — 검증용(사후 검증)

법원의 결론: 그 법이 적용된다
[s54] 원문: "구 임대주택법 제2조 제2호의2에 따른 공공건설임대주택으로서 종전의 규정이 계속 적용된다고 보아야 한다"

**미증명** (rule_gap): 이 매각은 분양전환이 아니어서 basis에 적을 날이 없고, 적용 법이 다툰 점이라 적용 조문을 받으면 순환이다. 국토교통부장관의 지정을 받지 않았다는 사실에서 매각일(2017. 6. 30.)에 시행되던 규율이 옛 임대주택법(2008년 법)이라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공공사업으로 조성된 택지인" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간은 10년이며" -/
  f2 : w.dutyYears = some 10
  /-- [s17] 원문: "원고는 2017. 6. 30. 피고 1 회사와 ‘원고가 피고 1 회사에 이 사건 임대주택을 매도하는’ 매매계약(이하 ‘이 사건 매매계약’이라고 한다)을 체결하였다" -/
  f3 : w.saleDate = some 20170630
  /-- [s52] 원문: "국토교통부장관으로부터 위와 같은 지정을 받은 적이 없음을 알 수 있다" -/
  f4 : w.publicOperator = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : lawAt w 20170630 = some .act2008 := by
  simp [lawAt, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 10
    saleDate := some 20170630
    publicOperator := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다214396-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s61] 원문: "이 사건 매매계약의 효력 유무가 달라질 여지가 있다"

**미증명** (court_undetermined): 피고 1 회사의 임대사업자 등록이 확정적으로 불가능한지에 따라 효력이 달라진다고 하고 파기환송했다. 등록 요건과 신의칙은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "공공사업으로 조성된 택지인" -/
  f1 : w.publicBuilt = some true
  /-- [s12] 원문: "임대의무기간은 10년이며" -/
  f2 : w.dutyYears = some 10
  /-- [s17] 원문: "원고는 2017. 6. 30. 피고 1 회사와 ‘원고가 피고 1 회사에 이 사건 임대주택을 매도하는’ 매매계약(이하 ‘이 사건 매매계약’이라고 한다)을 체결하였다" -/
  f3 : w.saleDate = some 20170630

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 10
    saleDate := some 20170630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2024Da214396
