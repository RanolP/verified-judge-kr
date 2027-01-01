import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2007-09-06 선고 2006두18522 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2006두18522.md` (sha256 `31fa16f21daf0aaa…`).
원심: 서울고등법원 2006-11-07 선고 2004누22574, precedent-kr `세무/하급심/서울고등법원_2006-11-07_2004누22574.md` (sha256 `50766190ede04b5d…`).
문장 대장: `docs/vat17/ledger/2006두18522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2006Du18522

namespace I1

/-!
## 쟁점 2006두18522-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s12] 원문: "위와 같은 원심의 사실인정과 판단은 정당하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2006-11-07 선고 2004누22574 · a28] 원문: "특별한 사정이 없는 한 디지틀조선애드가 리스이용자인 전광판들은 원고가 직접 사용하지 아니하고"
  상급심이 수긍함: [s12] "위와 같은 원심의 사실인정과 판단은 정당하고" -/
  a1 : w.directlyUses = some false
  /-- [s12] 원문: "위 전광판들의 리스이용자로서 위 전광판들을 주로 사용하는 디지틀조선애드가 부담하여야 할 비용" -/
  a2 : w.otherMainlyUses = some true

theorem holding (w : World) (ha : Assessments w) : Barred w := by
  have h : OtherUsersExpense w := ⟨ha.a1, ha.a2⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    directlyUses := some false
    otherMainlyUses := some true }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두18522-2 — 보정용

법원의 결론: 매입세액을 공제한다
[s12] 원문: "위와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 임료·전력비를 원고 자신의 사업 운영비로 본 것은 "사업과 직접 관련"의 평가다. 규칙에는 불공제 사유가 없음을 보이는 목표가 없고, 사업 관련성 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 위 송천빌딩 전광판에 관하여는 1998. 10. 27.부터" -/
  f1 : w.supplyYear = some 1998

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 1998 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006두18522-3 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s15] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 아성광고로부터 1998. 7. 31. 자 매입세금계산서를, 세종애드컴으로부터 2000. 7. 24. 자 매입세금계산서를 각 교부받아" -/
  f1 : w.issuedPeriod = some 19982
  /-- [s15] 원문: "원고는 아성광고로부터 1998. 7. 31. 자 매입세금계산서를" -/
  f2 : w.issuedByNext10th = some false
  /-- [s15] 원문: "1998. 6. 30.까지, 세종애드컴은 2000. 2. 1.부터 2000. 6. 30.까지 원고에게 각 광고용역을 제공하였는데, 원고는 아성광고로부터 1998. 7. 31. 자 매입세금계산서를" -/
  f3 : w.issuedAfterPeriod = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 용역의 공급시기가 실제 용역을 공급받은 시기와 과세기간을 달리하여 기재된 것" -/
  a1 : w.supplyPeriod = some 19981

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : WrongPeriod w ∧ ¬ ProvisoExcused w := by
  refine ⟨Or.inr ⟨19981, 19982, Or.inl ha.a1, hf.f1, by decide⟩, ?_⟩
  simp [ProvisoExcused, MistakeExcused, LateIssueExcused, SamePeriodConfirmed, IssueSpecialExcused, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyPeriod := some 19981
    issuedPeriod := some 19982
    issuedAfterPeriod := some true
    issuedByNext10th := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2006두18522-4 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s18] 원문: "위와 같은 원심의 사실인정은 정당한 것으로 수긍이 간다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "디지틀조선애드로부터 220,127,269원 상당의 가공의 매입세금계산서를 교부받아" -/
  f1 : w.supplied = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : NoSupply w := hf.f1
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.InputTax.Cases.C2006Du18522
