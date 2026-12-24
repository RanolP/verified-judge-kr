import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2002-04-12 선고 2000두2990 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-12_2000두2990.md` (sha256 `bcddae76181454bc…`).
문장 대장: `docs/cit25/ledger/2000두2990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2000Du2990

namespace I1

/-!
## 쟁점 2000두2990-1 — 보정용

법원의 결론: 처분이 그르다(쟁점 부분)
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: advertising
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "거래실적이 우수한 불특정 고객" -/
  f1 : w.toPublicAtLarge = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "소비자의 구매의욕을 자극함으로써 판매를 촉진하기 위한 것" -/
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

end I1

end VJK.CIT.Donation.Cases.C2000Du2990
