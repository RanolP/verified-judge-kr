import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1999-12-24 선고 98두16347 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-12-24_98두16347.md` (sha256 `8f4ee92ba2a04a2d…`).
문장 대장: `docs/cit67/ledger/98두16347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C98Du16347

namespace I1

/-!
## 쟁점 98두16347-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s18] 원문: "사외유출되어 소외 1에게 근로소득으로서 현실적으로 귀속되었다고 판단함과 아울러"

이 판결이 스스로 세운 법리로 증명함: actual_attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 대표이사로 재직하면서" -/
  f1 : w.position = some .registeredRep
  /-- [s17] 원문: "개인자금(비자금)을 조성하여 이를 마음대로 사용하였음을 알 수 있으므로" -/
  f2 : w.gain = some .personalUse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "소외 1에게 귀속된 금액 중에서 지출된 것이라는 점에 관한 입증이 없으므로" -/
  a1 : w.fundUse = some .unproven

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.specialShown ≠ some true → ActualChargeable w := by
  exact fun h => ⟨Or.inl hf.f1, Or.inl hf.f2, by simp [ActualExempt, CompanyUse, ha.a1, h]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .personalUse
    fundUse := some .unproven }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두16347-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s22] 원문: "그 부분에 관한 갑종근로소득세 및 방위세 징수처분이 위법하다고 판단한 조치는 옳고"

**미증명** (other): 후임 대표이사에게 귀속되었다는 증명이 없다는 판단이 곧 결론이다. 전제로 받으면 순환이고, 증명 실패에서 결론을 끌어내는 규칙은 두지 않았다.
-/

end I2

end VJK.CIT.Disposition.Cases.C98Du16347
