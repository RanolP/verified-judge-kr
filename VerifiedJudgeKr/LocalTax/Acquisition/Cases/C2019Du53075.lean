import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2020-01-16 선고 2019두53075 (취득세등경정거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2020-01-16_2019두53075.md` (sha256 `aa992fb1e2fc2df6…`).
문장 대장: `docs/acq7/ledger/2019두53075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2019Du53075

namespace I1

/-!
## 쟁점 2019두53075-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s30] 원문: "원심의 판단은 앞에서 본 법리에 기초한 것으로서"

이 판결이 스스로 세운 법리로 증명함: renewal_facility_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고에게 무상으로 양도되었다" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "이 사건 사업의 시행으로 용도가 폐지되는 대한민국 및 대구광역시 소유의 정비기반시설인 대구 수성구 (주소 2 생략) 외 16필지 구거 및 도로 합계 1,570㎡(이하 ‘이 사건 토지’라고 한다)는 원고에게 무상으로 양도되었다" -/
  f3 : w.timing = some .renewalFacility
  /-- [s29] 원문: "원고가 이 사건 토지를 취득한 시기는 이 사건 사업이 준공인가되어 관리청에 준공인가통지를 한 때인 2015. 8. 28.임을 전제로" -/
  f4 : w.date = 20150828
  /-- [s29] 원문: "준공인가되어 관리청에 준공인가통지를 한 때인 2015. 8. 28." -/
  f5 : w.completionNoticeDay = some 20150828
  /-- [s14] 원문: "원고는 2015. 10. 26. 이 사건 토지에 대한 취득세, 지방교육세 및 농어촌특별세(이하 ‘취득세 등’이라고 한다)를 신고·납부하였다" -/
  f6 : w.assessedDay = some 20151026

theorem holding (w : World) (hf : Findings w) : AcquiredOn w w.date ∧ WithinPeriod w := by
  have h : AcquiredOn w w.date := by
    simp only [AcquiredOn, hf.f3, hf.f4]
    exact hf.f5
  exact ⟨h, w.date, 20151026, h, hf.f6, by rw [hf.f4]; decide, by rw [hf.f4]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift
    date := 20150828
    timing := some .renewalFacility
    completionNoticeDay := some 20150828
    assessedDay := some 20151026 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두53075-2 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s33] 원문: "이 사건 토지의 취득세 납세의무자에 관한 판단을 누락하는 등의 잘못이 없다"

**미증명** (other): 다툼은 이 토지가 비조합원용이어서 조합이 납세의무자인지이다. "비조합원용 토지"라는 원심 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고에게 무상으로 양도되었다" -/
  f2 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2019Du53075
