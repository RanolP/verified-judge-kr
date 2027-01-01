import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-02-08 선고 2017두67810 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-08_2017두67810.md` (sha256 `9427a9699efad901…`).
문장 대장: `docs/acq7/ledger/2017두67810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du67810

namespace I1

/-!
## 쟁점 2017두67810-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s23] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: trustor_before2016
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "쟁점부동산을 사실상 취득한 것으로 보고" -/
  f1 : w.subject = .property
  /-- [s13] 원문: "원고가 양도인들의 위 채무를 모두 인수하는 조건으로 원고에게 양도하기로 하는 계약" -/
  f2 : w.cause = .sale
  /-- [s16] 원문: "2012. 12. 3. 쟁점부동산을 사실상 취득한 것으로 보고" -/
  f3 : w.date = 20121203
  /-- [s14] 원문: "그 지분을 이 사건 담보신탁계약 해지 후 원고에게 이전하기로 하는 내용" -/
  f4 : ¬ w.registeredOwn

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "사회통념상 대금의 거의 전부가 지급되었다고 볼 만한 정도의 대금지급을 이행하였다고 보기 어려우므로" -/
  a1 : ¬ w.almostAllPaid
  /-- [s22] 원문: "사회통념상 대금의 거의 전부가 지급되었다고 볼 만한 정도의 대금지급을 이행하였다고 보기 어려우므로" -/
  a2 : ¬ w.paidInFull

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable w ∧ ¬ TrustorLiable w := by
  refine ⟨?_, ?_⟩
  · simp [Liable, PropertyLiable, Acquired, ByTitle, ByPayment, NearlyPaid, hf.f1, hf.f2, hf.f4, ha.a1, ha.a2]
  · simp [TrustorLiable, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    date := 20121203 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du67810
