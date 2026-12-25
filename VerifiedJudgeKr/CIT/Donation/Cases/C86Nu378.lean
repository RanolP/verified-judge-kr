import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1987-04-14 선고 86누378 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-14_86누378.md` (sha256 `0b40514f07805383…`).
문장 대장: `docs/cit25/ledger/86누378.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C86Nu378

namespace I4

/-!
## 쟁점 86누378-4 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s26] 원문: "원심이 그 인정과 같은 비용을 광고선전비로서 인정한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: advertising
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "초청대상자에 아무런 제한을 두지 않고 불특정 다수의 예상고객에게" -/
  f1 : w.toPublicAtLarge = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "콘도미니엄 시설현장에 초치하여 판매촉진을 하고자" -/
  a1 : w.aimPromotion

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotEntertainment w := by
  exact .advertising hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toPublicAtLarge := true
    aimPromotion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Donation.Cases.C86Nu378
