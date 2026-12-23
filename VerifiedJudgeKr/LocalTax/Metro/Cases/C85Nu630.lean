import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-01-21 선고 85누630 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-01-21_85누630.md` (sha256 `f286ed56083b9d4f…`).
문장 대장: `docs/metro13/ledger/85누630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu630

namespace I1

/-!
## 쟁점 85누630-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "같은 취지에서 등록세 중과세대상이 아니라고 본 원심판단은 정당하고"

**미증명** (no_facts): 판결문에 법인 설립일·부동산 취득일·등기일이 없고, 취득이 설립 이후라는 사실 구절도 없다. 그래서 설립 이전 취득분 갈래(BeforeScope 가운데 1984. 4. 6. 이후의 '설립과 관련하여 취득' 갈래)를 닫지 못해 ¬ Scope w, ¬ Heavy w에 이르지 못한다. 법원은 '설립 이후 5년 이내에 그 사업에 사용하기 위하여 취득하는 부동산등기'에 해당하지 않는다는 것만 판단했고, 그 부분(¬ AfterScope w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "1985.8.26. 대통령령 제11751호로 개정되기 전의것" -/
  f2 : w.decreeBefore = some 11751
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m1] 원문: "지방세법 제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s13] 원문: "등록세 중과세대상이 아니라고 본 원심판단은 정당하고" -/
  f5 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고법인이 그 사업에 사용하기 위하여 취득한 것이라고 볼 수 없으므로" -/
  a1 : ¬ w.ownUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AfterScope w := by
  intro h
  rcases h with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, _, _, h⟩ | ⟨_, _, _, h⟩
  · have h2 := h.2
    rw [hf.f5] at h2
    cases h2
  · have h1 := h.1
    simp [decreeHas, hf.f2] at h1
  · exact ha.a1 h
  · exact ha.a1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 11751 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu630
