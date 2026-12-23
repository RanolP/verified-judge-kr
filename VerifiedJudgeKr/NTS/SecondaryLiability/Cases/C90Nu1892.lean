import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1990-08-28 선고 90누1892 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-28_90누1892.md` (sha256 `1724c64646c329db…`).
문장 대장: `docs/nts39/ledger/90누1892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C90Nu1892

namespace I1

/-!
## 쟁점 90누1892-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원고를 소외회사의 사업양수인에 해당하는 것으로 판단하였는 바, 기록에 의하여 살펴보면 위와 같은 원심의 사실인정과 판단은 정당하고"

**미증명** (no_facts): 법원은 원고의 상고이유에 대하여 사업양수인 해당 여부(포괄 승계)만 판단했다. 원고가 책임지는 부분의 국세가 양도 당시 이미 양도인에게 부과되어 있었다는 사실(부과일·양도일)과 그 사업에 관한 국세라는 판단을 말하는 구절이 없어 Scope41 w의 taxOfBusiness·Timing41이 증명되지 않는다. 사업양수인 요건(Transferee w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s13] 원문: "원고가 1988.4.27.에 고지받은 과세처분" -/
  f2 : w.noticeDate = 19880427

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고를 소외회사의 사업양수인에 해당하는 것으로 판단하였는 바, 기록에 의하여 살펴보면 위와 같은 원심의 사실인정과 판단은 정당하고" -/
  a1 : w.comprehensive

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Transferee w := by
  exact ⟨ha.a1, Or.inl (by simp [Decree2019Off, hf.f1, hf.f2])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := 19880427
    comprehensive := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 90누1892-3 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s16] 원문: "사업양수인인 원고에게 제2차 납세의무를 지울 수 없으므로 이 부분에 대한 과세처분이 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "갱정처분에 의하여 증액된 16,836,480원 부분은 위 사업의 양도, 양수 후에 사업양도인에 대하여 부과된 것" -/
  f1 : w.taxKind = .officialAssessed
  /-- [s16] 원문: "위 사업의 양도, 양수 후에 사업양도인에 대하여 부과된 것" -/
  f2 : ∀ d, w.assessDate = some d → w.transferDate < d

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  intro h
  rcases h with ⟨_, d, hd, hle⟩ | ⟨_, hfx⟩
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (hf.f2 d hd) hle)
  · simp only [FixedBy, hf.f1] at hfx
    obtain ⟨d, hd, hle⟩ := hfx
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (hf.f2 d hd) hle)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxKind := .officialAssessed
    transferDate := 20000101
    assessDate := some 20000102 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C90Nu1892
