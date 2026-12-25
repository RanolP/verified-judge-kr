import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2007-05-10 선고 2005두1541 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-10_2005두1541.md` (sha256 `3039c09bc4958222…`).
문장 대장: `docs/pit20/ledger/2005두1541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2005Du1541

namespace I2

/-!
## 쟁점 2005두1541-2 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s18] 원문: "이 사건 주식매수선택권 행사이익은 기타소득이라고 판단하였는바"

**미증명** (rule_gap): 제22호 해당은 사실에서 나온다(partial). 그러나 다툼은 근로소득인지 여부이고, 제21조 제1항 본문의 "근로소득 외" 요건은 "근로계약관계가 종료된 상태이므로 근로소득이라고 보기 어려운"이라는 분류 판단 그 자체 외에는 끌어낼 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되어 2003. 12. 30. 법률 제7006호로 개정되기 전의 것)" -/
  f1 : w.era = some .y2001
  /-- [s18] 원문: "이 사건 주식매수선택권 행사이익" -/
  f2 : w.payment = some .stockOptionGain
  /-- [s17] 원문: "원고회사에 재직 중에 주식매수(매입)선택권을 부여받았다가" -/
  f3 : w.optionGrantedInService = some true
  /-- [s17] 원문: "퇴직 후 이를 행사한 사실" -/
  f4 : w.exercisedAfterRetirement = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StockOptionOther w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    era := some .y2001
    payment := some .stockOptionGain
    optionGrantedInService := some true
    exercisedAfterRetirement := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.IncomeClass.Cases.C2005Du1541
