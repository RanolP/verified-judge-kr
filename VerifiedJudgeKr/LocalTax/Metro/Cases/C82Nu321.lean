import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1982-12-28 선고 82누321 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-28_82누321.md` (sha256 `7bc3483b0d332ca4…`).
문장 대장: `docs/metro13/ledger/82누321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu321

namespace I1

/-!
## 쟁점 82누321-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "등록세중과세 대상이 되지 않는다고 할 것이고"

**미증명** (rule_gap): 법원은 '직접 그 업무에 사용하기 위하여 취득하는 부동산등기'가 아니라는 판단(¬ ownUse)으로 중과 대상이 아니라고 했다. 규칙에서 ¬ Scope를 끌어내려면 1985. 8. 26. 개정(대통령령 제11751호)과 1984. 4. 6. 개정(제11399호) 이후의 범위 규정이 적용되지 않음(Off, OffB)을 보여야 하는데, 규칙의 Off는 '제n호로 개정되기 전의 것' 표기(decreeBefore)나 등기일로만 나온다. 이 판결문은 적용 시행령을 '이 사건 당시 시행된 … 시행령(1978.12.30. 대통령령 제9274호)'라고만 적었고(decreeAsOf = some 9274) 등기일·설립일을 적지 않았다. 규칙은 '적용 시행령이 제9274호다'에서 뒤 개정의 부적용을 끌어내지 못한다. 부분 증명: 1985. 8. 26. 개정이 적용되지 않으면 설립 등 이후 등기의 범위(AfterScope)에 들지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "법인 등의 설립, 설치, 전입에 따른 부동산등기 인가, 그 설립, 설치, 전입 이후의 등기인가의 여부에 따라" -/
  f1 : w.basis = .metroCorp
  /-- [s13] 원문: "등록세중과세 대상이 되지 않는다" -/
  f2 : w.tax = .registration
  /-- [m2] 원문: "구 지방세법시행령(1978.12.30. 대통령령 제9274호)" -/
  f3 : w.decreeAsOf = some 9274
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 법인이 직접 그 업무에 사용되는 고정재산적 성질을 가지는 부동산취득에 관한 등기에는 해당되지 아니하므로" -/
  a1 : ¬ w.ownUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Off w 11751 19850826 → ¬ AfterScope w := by
  intro hoff h
  rcases h with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, ho⟩ | ⟨_, _, _, ho⟩
  · rw [hf.f2] at ht
    cases ht
  · rcases hoff with hl | ⟨t, ht, hlt⟩
    · simp [decreeLacks, hf.f4] at hl
    · rcases hon.2 with ⟨t', ht', hle⟩ | ⟨a, ha', hle⟩
      · rw [ht] at ht'
        cases ht'
        exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hle)
      · rw [hf.f3] at ha'
        cases ha'
        exact absurd hle (by decide)
  · exact ha.a1 ho
  · exact ha.a1 ho

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9274 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu321
