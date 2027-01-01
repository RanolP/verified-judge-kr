import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1992-01-21 선고 91누7637 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-01-21_91누7637.md` (sha256 `153d000a4f7a7861…`).
문장 대장: `docs/pit101/ledger/91누7637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C91Nu7637

namespace I1

/-!
## 쟁점 91누7637-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s9] 원문: "부당행위계산에 해당된다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: no_purpose_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s9] 원문: "무상으로 사용하게 한 행위" -/
  f2 : w.deal = .provide
  /-- [s9] 원문: "무상으로 사용하게" -/
  f3 : w.price = 0
  /-- [s13] 원문: "각 년도별 임대료를 산정" -/
  f4 : w.income = .realEstateRent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "특수관계에 있는 소외 회사" -/
  a1 : w.relatedFound
  /-- [s9] 원문: "합리적인 경제인이 취할 정상적인 거래가 될 수 없어" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨?_, ha.a2⟩
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f4], Or.inr (Or.inr (Or.inr ha.a1)), by simp [TypeMet, hf.f1, hf.f2, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    deal := .provide
    price := 0
    income := .realEstateRent
    relatedFound := True
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C91Nu7637
