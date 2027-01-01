import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2025-05-29 선고 2023두41314 (부가가치세부과처분등취소청구[실제 거래의 주체가 아닌 제3자 명의로 세금계산서를 발급·수취한 경우 사실과 다른 세금계산서에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-05-29_2023두41314.md` (sha256 `0dc7cd23552055af…`).
문장 대장: `docs/nts26/ledger/2023두41314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2023Du41314

namespace I1

/-!
## 쟁점 2023두41314-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s85] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 국세기본법상 장기부과제척기간의 적용 요건인 부정행위의 판단 기준에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 2011 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 그래서 StartsOn을 끌어낼 수 없다. 부정행위로 포탈했다는 장기 기간의 요건(Long w)만 부분 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 원심 a56·제1심 b144는 기산일을 '2009. 4. 1.(2008사업연도)부터 2013. 4. 1.(2012사업연도)까지'로 양 끝만 적고, 이 쟁점 사업연도의 날짜는 적지 않는다. 가운데 해를 끼워 넣을지는 사람이 정할 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2011사업연도부터 2017사업연도까지의 법인세(가산세 포함) 합계 2,689,152,010원" -/
  f1 : w.tax = .corporate
  /-- [s20] 원문: "법인세 본세와 일반과소신고가산세" -/
  f2 : w.levy = .principal
  /-- [s20] 원문: "원고 2 회사에 대하여는" -/
  f3 : w.liable = .taxpayer
  /-- [s20] 원문: "2019. 1. 18.부터 2019. 4. 1.까지 사이에" -/
  f4 : 20190118 ≤ w.assessed ∧ w.assessed ≤ 20190401
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "원고 모회사들은 일련의 부정행위를 저질러" -/
  a1 : w.fraudAct
  /-- [s84] 원문: "국가의 조세수입 감소를 초래하였을 뿐만 아니라 법인세 포탈의 목적도 있었으므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Long w := by
  exact Or.inl ⟨ha.a1, ha.a2, by simp [hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20190118
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두41314-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s85] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 국세기본법상 장기부과제척기간의 적용 요건인 부정행위의 판단 기준에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 2009 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 그래서 StartsOn을 끌어낼 수 없다. 부정행위로 포탈했다는 장기 기간의 요건(Long w)만 부분 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 원심 a56·제1심 b144는 기산일을 '2009. 4. 1.(2008사업연도)부터 2013. 4. 1.(2012사업연도)까지'로 양 끝만 적고, 이 쟁점 사업연도의 날짜는 적지 않는다. 가운데 해를 끼워 넣을지는 사람이 정할 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2008사업연도부터 2017사업연도까지의 법인세(가산세 포함) 합계 1,407,351,940원" -/
  f1 : w.tax = .corporate
  /-- [s20] 원문: "법인세 본세와 일반과소신고가산세" -/
  f2 : w.levy = .principal
  /-- [s20] 원문: "원고 3 회사에 대하여는" -/
  f3 : w.liable = .taxpayer
  /-- [s20] 원문: "2019. 1. 18.부터 2019. 4. 1.까지 사이에" -/
  f4 : 20190118 ≤ w.assessed ∧ w.assessed ≤ 20190401
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "원고 모회사들은 일련의 부정행위를 저질러" -/
  a1 : w.fraudAct
  /-- [s84] 원문: "국가의 조세수입 감소를 초래하였을 뿐만 아니라 법인세 포탈의 목적도 있었으므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Long w := by
  exact Or.inl ⟨ha.a1, ha.a2, by simp [hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20190118
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023두41314-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s71] 원문: "앞서 본 각 가산세에 대해서도 마찬가지로 10년의 부과제척기간이 적용된다고 보아야 한다"

**미증명** (no_facts): 2011 사업연도 법인세의 신고기한(사업연도 종료일, 기산일의 재료)을 날짜로 말하는 구절이 없고, 법원도 기산일을 밝히지 않았다. 그래서 StartsOn을 끌어낼 수 없다. 이 가산세가 본세와 같은 기간이 적용되는 것(Main w)이고 본세에 부정행위 포탈이 있다는 점(Long w)만 부분 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 원심 a56·제1심 b144는 기산일을 '2009. 4. 1.(2008사업연도)부터 2013. 4. 1.(2012사업연도)까지'로 양 끝만 적고, 이 쟁점 사업연도의 날짜는 적지 않는다. 가운데 해를 끼워 넣을지는 사람이 정할 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2011사업연도부터 2017사업연도까지의 법인세(가산세 포함) 합계 2,689,152,010원" -/
  f1 : w.tax = .corporate
  /-- [s20] 원문: "일반과소신고가산세, 부당과소신고가산세, 납부불성실가산세" -/
  f2 : w.levy = .filingPenalty
  /-- [s20] 원문: "원고 2 회사에 대하여는" -/
  f3 : w.liable = .taxpayer
  /-- [s20] 원문: "2019. 1. 18.부터 2019. 4. 1.까지 사이에" -/
  f4 : 20190118 ≤ w.assessed ∧ w.assessed ≤ 20190401
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s84] 원문: "원고 모회사들은 일련의 부정행위를 저질러" -/
  a1 : w.fraudAct
  /-- [s84] 원문: "국가의 조세수입 감소를 초래하였을 뿐만 아니라 법인세 포탈의 목적도 있었으므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Main w ∧ Long w := by
  exact ⟨Or.inr hf.f2, Or.inl ⟨ha.a1, ha.a2, by simp [hf.f1]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    levy := .filingPenalty
    assessed := 20190118
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023두41314-4 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s81] 원문: "이러한 원심의 판단에 장기부과제척기간에 관한 법리를 오해하는 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: listed_penalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2011년 1기분부터 2017년 2기분까지의 부가가치세(가산세 포함) 합계 4,744,080,540원" -/
  f1 : w.tax = .vat
  /-- [s80] 원문: "원고 1 회사에 대한 세금계산서위장수취가산세에 대하여 구 국세기본법 제26조의2 제1항 제1호의2 (다)목에 따라" -/
  f2 : w.levy = .listed
  /-- [s18] 원문: "원고 1 회사에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s18] 원문: "2019. 1. 21.부터 2019. 4. 1.까지 사이에" -/
  f4 : 20190121 ≤ w.assessed ∧ w.assessed ≤ 20190401
  /-- [s17] 원문: "2011년부터 2017년까지, 원고 1 회사가 원고 2 회사로부터 라면스프 원료를 공급받았음에도 소외 3 회사 명의로 발급된 세금계산서(계산서 포함)를" -/
  f5 : 20110101 ≤ w.invoiceOn
  /-- [s18] 원문: "세금계산서위장수취가산세 등으로 2011년 1기분부터 2017년 2기분까지의 부가가치세(가산세 포함)" -/
  f6 : ∃ y h, w.vatPeriod = some (y, h) ∧ 2011 ≤ y ∧ y ≤ 2017
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s80] 원문: "원고 1 회사가 부정행위로 구 부가가치세법 제60조 제3항 제4호에 따른 위장세금계산서를 수취한 이상" -/
  a1 : w.fraudAct

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Within w := by
  obtain ⟨y, h, hp, hy1, hy2⟩ := hf.f6
  have hs : StartsOn w (nextDay (vatDueOn w y h)) :=
    .penaltyVat y h hf.f3 (by simp [Main, hf.f2]) hf.f1 hf.f7 hp
  have hlo : 20110726 ≤ nextDay (vatDueOn w y h) := by
    have hy : y = 2011 ∨ y = 2012 ∨ y = 2013 ∨ y = 2014 ∨ y = 2015 ∨ y = 2016 ∨ y = 2017 := by omega
    rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> cases h <;>
      exact (vatStart_between w _ _ 20110726 20180209 (by decide)).1
  refine ⟨_, 10, hs, .listedPenalty hf.f2 (by simp [hf.f3]) hf.f5 ha.a1, ?_⟩
  exact Nat.lt_of_le_of_lt hf.f4.2 (Nat.lt_of_lt_of_le (by decide : 20190401 < 20110726 + 10000 * 10)
    (Nat.add_le_add_right hlo _))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    levy := .listed
    assessed := 20190121
    invoiceOn := 20110101
    fraudAct := True
    vatPeriod := some (2011, .first) }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, ⟨by decide, by decide⟩, by decide, ⟨2011, .first, rfl, by decide, by decide⟩, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Limitation.Cases.C2023Du41314
