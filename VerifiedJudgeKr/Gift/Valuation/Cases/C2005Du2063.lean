import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2007-01-25 선고 2005두2063 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-01-25_2005두2063.md` (sha256 `7b9ab00bb57fd723…`).
원심: 서울고등법원 2005-01-13 선고 2004누4453, precedent-kr `세무/하급심/서울고등법원_2005-01-13_2004누4453.md` (sha256 `0a5c554555f617bf…`).
제1심: 서울행정법원 2004-02-10 선고 2003구합11698, precedent-kr `세무/하급심/서울행정법원_2004-02-10_2003구합11698.md` (sha256 `b9d91d0768040517…`).
문장 대장: `docs/inh60/ledger/2005두2063.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du2063

namespace I1

/-!
## 쟁점 2005두2063-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "같은 취지의 원심 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 법리오해 등의 위법이 없다"

**미증명** (rule_gap): 쟁점은 1주당 순손익가치를 '사업연도 종료일 현재의 발행주식총수'로 계산하게 한 시행령·시행규칙 규정이 실질과세원칙·시가주의원칙에 위배되는지다. 규칙은 보충적 평가방법의 산식(구 시행령 제5조 제6항, 상증세법 시행령 제54조·제56조)을 옮기지 않고 suppApplied로만 받는다. 판결문에는 사실 문장이 없다: 평가기준일, 재산의 종류, 과세관청이 보충적 평가방법으로 평가했다는 사실, 시가를 산정하기 어렵다는 판단을 말하는 구절이 모두 없다. 법원의 판단(s9, s10)도 다투어진 산정요소 하나에 관한 것이어서 '보충적 평가방법을 법령대로 적용했다'(suppApplied) 전체를 말하지 않으므로 판단 전제로 받지 않았다. 참조조문이 구 상속세법과 상증세법을 함께 들어 적용 법률도 하나로 정할 수 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2005두2063-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "원고들의 주장을 배척한 것은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 상증법 시행령 제29조 제2항 제1호 산식에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: pre_issue_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 1997. 6. 26. 자 증자 전의 1주당 평가가액을 산정함에 있어 위 상증법 시행령 제54조 내지 제56조의 보충적 평가방법" -/
  f1 : w.act = some .ietga
  /-- [제1심 서울행정법원 2004-02-10 선고 2003구합11698 · b19] 원문: "구 상속세및증여세법(2000. 12. 29. 법률 제6301호로 개정되기 전의 것, 이하 같다) 제39조의 규정에 의하여 각 신주의 평가가액과 인수가액의 차액 상당의 이익을 증여한 것으로 의제하되"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없는 사실이다(b55). 원심이 제1심 이유를 인용했다(a10-a12). -/
  f2 : w.cause = .gift
  /-- [제1심 서울행정법원 2004-02-10 선고 2003구합11698 · b52] 원문: "증자 전의 1주당 평가가액=(19,687원+191,693원)÷ 2 = 105,690원"
  상급심에서 파기·배척되지 않음: 피고의 1주당 가액 계산표(b43-b54)로 다툼 없는 사실이다(b55). 증자 전 순자산가치(b46)와 최근 3년 순손익가치(b51)를 평균한 것이어서 시행령 제54조~제56조의 산식이다. 다툰 것은 이 방법이 옳은지다. -/
  f3 : w.preIssueValue = some .supplementaryJustBefore

theorem holding (w : World) (hf : Findings w) : PreIssueValueRight w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    preIssueValue := some .supplementaryJustBefore }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2005Du2063
