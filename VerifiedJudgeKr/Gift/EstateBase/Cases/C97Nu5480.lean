import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1998-12-23 선고 97누5480 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-23_97누5480.md` (sha256 `972e7b49e18c5b91…`).
문장 대장: `docs/inh13/ledger/97누5480.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C97Nu5480

namespace I1

/-!
## 쟁점 97누5480-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s8] 원문: "처분한 것으로 인정한 조치는 정당한 것으로 여겨지고"

**미증명** (no_facts): 주식 처분금액(amt2y)과 용도가 명백하지 않다는 판단(usageUnclear)을 말하는 구절이 없다. 판결문은 처분 시기(2년 이내)만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 5193
  /-- [s8] 원문: "이 사건 상속개시일인 1993. 10. 8." -/
  f2 : w.death = some 19931008
  /-- [s8] 원문: "이 사건 주식을 이 사건 상속개시일인 1993. 10. 8.로부터 역산하여 2년 이내인 같은 해 3. 3.에 처분한 것으로 인정한 조치는 정당한 것으로 여겨지고" -/
  f3 : w.source = .disposal
  /-- [s8] 원문: "이 사건 주식을 이 사건 상속개시일인 1993. 10. 8.로부터 역산하여 2년 이내인 같은 해 3. 3.에 처분한 것으로 인정한 조치는 정당한 것으로 여겨지고" -/
  f4 : w.actTiming = .on 19930303

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Old1 w ∧ ActWithin w w.actTiming 2 := by
  refine ⟨by simp [Old1, verIn, hf.f1], ?_⟩
  rw [hf.f4]
  exact ⟨19931008, hf.f2, by simp [Within]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5193
    death := some 19931008
    source := .disposal
    actTiming := .on 19930303 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누5480-2 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s13] 원문: "위 인출금에서 입금액을 공제한 1,077,642,405원(2,831,294,905원 - 1,753,652,500원)만을 처분가액으로 보는 한편 그 용도가 객관적으로 명백하지 아니하다는 이유로 이를 이 사건 상속세 과세가액에 산입할 금액으로 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면, 원심의 이와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 법원의 결론은 '인출금 합계가 아니라 입금액을 뺀 1,077,642,405원만 산입한다'(피고 상고 기각, 그 초과 산입 부분이 위법)는 것인데, unlawful에 허용된 목표(¬ Presumed w, SmallShortfall w)는 산입 금액의 일부만 위법하다는 것을 말하지 못한다. 규칙에는 산입액을 말하는 PresumedAmount가 있으나, 그것을 쓰려면 용도를 입증하지 못한 금액(unexplained 1,077,642,405원)을 전제로 받아야 해 법원의 결론 금액을 그대로 받게 된다. 순인출액 자체는 기준을 채우고 용도가 불명하여 규칙으로도 Presumed w가 나오므로 ¬ Presumed w는 증명되지 않는다(법원 판단과 어긋나지 않는다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 5193
  /-- [s13] 원문: "각 예금계좌에서 인출한 금액" -/
  f2 : w.source = .withdrawal
  /-- [s13] 원문: "이 사건 상속개시일로부터 역산하여 2년 이내인 1991. 10. 9.까지 사이에 각 예금계좌에서 인출한 금액" -/
  f3 : w.actTiming = .within 2
  /-- [s13] 원문: "각 예금계좌에서 인출한 금액은 합계 2,831,294,905원" -/
  f4 : w.amt2y = some 2831294905
  /-- [s13] 원문: "인출 후 각 예금계좌에 입금한 금액은 합계 1,753,652,500원인 사실을 인정한 다음" -/
  f5 : w.redeposit2y = some 1753652500

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 용도가 객관적으로 명백하지 아니하다는 이유로 이를 이 사건 상속세 과세가액에 산입할 금액으로 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면, 원심의 이와 같은 사실인정과 판단은 정당하고" -/
  a1 : w.usageUnclear

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ThresholdMet w := by
  refine Or.inr (Or.inl ⟨by simp [Old1, verIn, hf.f1], by simp [ActWithin, hf.f3], 1077642405, ?_, by decide⟩)
  simp [Net2, Net, hf.f2, hf.f4, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5193
    source := .withdrawal
    actTiming := .within 2
    amt2y := some 2831294905
    redeposit2y := some 1753652500
    usageUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 97누5480-3 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s16] 원문: "구 상속세법 제4조 제1항에 의하여 이 사건 상속세 과세가액에서 공제하여야 한다고 판단하였는바, 기록에 비추어 살펴보면, 원심의 이와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "합계 11억 원을 차용한 사실을 인정한 다음" -/
  f1 : w.item = .debt
  /-- [s16] 원문: "위 차용금 채무 11억 원은 이 사건 상속개시 당시 망인이 부담하고 있던 채무로서" -/
  f2 : w.owed = true

theorem holding (w : World) (hf : Findings w) : ResidentDeduction w := by
  simp only [ResidentDeduction, hf.f1]
  exact hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.EstateBase.Cases.C97Nu5480
