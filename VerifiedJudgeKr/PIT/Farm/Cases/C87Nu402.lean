import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1987-10-13 선고 87누402 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_87누402.md` (sha256 `f151e3e01d5efbbd…`).
문장 대장: `docs/farm69/ledger/87누402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C87Nu402

namespace I1

/-!
## 쟁점 87누402-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s9] 원문: "기록에 대조하여 살펴보면 원심의 위와 같은 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호" -/
  f1 : w.basis = .pit5d
  /-- [s9] 원문: "인근주민들이 쓰레기를 버리기도 하고, 승낙없이 일부씩 일구어 경작을 하기도 하자 원고가 그 위에 오동나무를 심고 주위에 철망을 친 후 소외 김광렬로 하여금 이를 관리하면서 그 대가로 밭작물을 간작하게 한 것에 불과하므로" -/
  f2 : ∀ s, s ∈ w.spells → s.tiller = .other
  /-- [s9] 원문: "원고가 이 사건 토지들에 대하여 그동안 3회에 걸쳐 농지세를 납부한 사실은 인정되나" -/
  f3 : w.farmTaxPaid = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지들을 원고의 계산과 책임아래 다른 사람을 고용하여 경작한 것이라고 볼 수 없다" -/
  a1 : ¬ w.ownAccount

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  refine not_requisite_of_not_years w (by simp [hf.f1]) (not_years_of_none w ?_)
  intro s hs ⟨ht, _⟩
  rw [hf.f2 s hs] at ht
  exact ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    farmTaxPaid := true
    spells := [{ tiller := .other, start := 19671228, stop := 19790930 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C87Nu402
