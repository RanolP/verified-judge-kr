import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2019-08-30 선고 2016두62726 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-08-30_2016두62726.md` (sha256 `7d10c5da2a073610…`).
문장 대장: `docs/nts26/ledger/2016두62726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2016Du62726

namespace I1

/-!
## 쟁점 2016두62726-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s21] 원문: "그 부과제척기간이 경과한 후의 것으로서 무효이다"

**미증명** (rule_gap): 2008년 제1기분 명의위장등록가산세. 규칙(StartsOn)에는 본세와 무관한 별도 가산세의 기산일을 정하는 생성자가 없고(rules_notes '규칙에 없는 것'), 판결문도 기산일을 날짜로 적지 않고 '역수상 명백'하다고만 한다. 그래서 Period.separatePenalty가 요구하는 '기산일이 1995. 1. 1. 이후'를 보일 날짜가 없다. 법원 판단(부과할 수 있는 날부터 5년이 지난 2014. 3. 10. 처분)은 판단 전제로 옮겼고, 명의위장등록가산세의 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이를 부과할 수 있는 날부터 5년이 경과하였음이 역수상 명백한 2014. 3. 10. 이루어졌으므로" -/
  a1 : ∃ d, StartsOn w d ∧ d + 50000 ≤ w.assessed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 5 := by
  intro d h
  exact .separatePenalty (Or.inl hf.f1) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310
    startShift := some 20090101 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨⟨20090101, .shifted _ rfl (by decide), by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두62726-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s21] 원문: "그 부과제척기간이 경과한 후의 것으로서 무효이다"

**미증명** (rule_gap): 2008년 제2기분 명의위장등록가산세. 규칙(StartsOn)에는 본세와 무관한 별도 가산세의 기산일을 정하는 생성자가 없고(rules_notes '규칙에 없는 것'), 판결문도 기산일을 날짜로 적지 않고 '역수상 명백'하다고만 한다. 그래서 Period.separatePenalty가 요구하는 '기산일이 1995. 1. 1. 이후'를 보일 날짜가 없다. 법원 판단(부과할 수 있는 날부터 5년이 지난 2014. 3. 10. 처분)은 판단 전제로 옮겼고, 명의위장등록가산세의 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이를 부과할 수 있는 날부터 5년이 경과하였음이 역수상 명백한 2014. 3. 10. 이루어졌으므로" -/
  a1 : ∃ d, StartsOn w d ∧ d + 50000 ≤ w.assessed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 5 := by
  intro d h
  exact .separatePenalty (Or.inl hf.f1) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310
    startShift := some 20090101 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨⟨20090101, .shifted _ rfl (by decide), by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두62726-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s26] 원문: "이 사건 제1처분 중 부과제척기간이 도과하지 않은 2009년 제1기분 내지 2013년 제1기분 명의위장등록가산세 부과처분"

**미증명** (rule_gap): 2009년 제1기분~2013년 제1기분 명의위장등록가산세. 규칙(StartsOn)에는 본세와 무관한 별도 가산세의 기산일을 정하는 생성자가 없고, 판결문에도 이 과세기간들의 기산일(또는 신고기한)을 날짜로 적은 구절이 없다. 법원은 '부과제척기간이 도과하지 않은'이라고 결론만 말했으므로 이를 전제로 받을 수 없다. 명의위장등록가산세의 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, 19950101 ≤ d → Period w d 5 := by
  intro d h
  exact .separatePenalty (Or.inl hf.f1) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2016Du62726
