import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1990-02-13 선고 89누152 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누152.md` (sha256 `a264c6f2f9f0bf63…`).
문장 대장: `docs/cit67/ledger/89누152.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C89Nu152

namespace I2

/-!
## 쟁점 89누152-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s11] 원문: "법인의 수익으로서 장부에 기장되지 아니한 금액은 특별한 사정이 없는 한 사외로 유출된 것으로 보는 것이 타당하므로"

이 판결이 스스로 세운 법리로 증명함: omitted_borrowing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이와 같은 법인의 수익으로서 장부에 기장되지 아니한 금액" -/
  f1 : w.booking = some .omittedBorrowing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 증인들의 증언내용은 위 사채원금이 위 소외 회사의 시설투자비, 개발비와 운영자금 일부로 쓰여졌다고 막연하게 진술하고 있음에 지나지 않을 뿐 아니라" -/
  a1 : ¬ w.retained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Outflowed w ∧ ¬ w.retained := by
  refine ⟨?_, ha.a1⟩
  simp [Outflowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedBorrowing }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C89Nu152
