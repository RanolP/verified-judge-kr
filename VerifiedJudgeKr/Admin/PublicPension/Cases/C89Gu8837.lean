import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울고등법원 1989-12-12 선고 89구8837 (재직기간합산거부처분취소청구사건)

원문: precedent-kr `일반행정/하급심/서울고등법원_1989-12-12_89구8837.md` (sha256 `2b2a9319a58ac583…`).
문장 대장: `docs/opens65/ledger/89구8837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C89Gu8837

namespace I1

/-!
## 쟁점 89구8837-1 — 검증용(사후 검증)

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s25] 원문: "원고가 정년퇴직하여 신청당시 공무원의 지위에 있지 아니함에도 불구하고 이 사건 재직기간의 합산 및 소급재직기간통산신청을 하였음을 이유로 그 각 신청을 반려(거부)한 피고의 처분은 적법하다"

이 판결이 스스로 세운 법리로 증명함: apply_in_office, apply_in_office_retro
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 재직기간의 합산 및 소급재직기간통산신청" -/
  f1 : w.service = some .prior ∨ w.service = some .retroactive
  /-- [s8] 원문: "퇴직 이후인 1989.3.29. 피고에 대하여" -/
  f2 : w.inOfficeAtApplication = some false
  /-- [s8] 원문: "1988.12.31. 정년퇴직한 사실" -/
  f3 : w.exit = some (.actual 19881231)
  /-- [s8] 원문: "퇴직 이후인 1989.3.29. 피고에 대하여" -/
  f4 : w.appliedOn = some 19890329

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  intro h
  rcases hf.f1 with hs | hs
  · simp only [Counted, hs, PriorCounted, ProperlyApplied, hf.f2] at h
    rcases h.1.2 with ⟨h, _⟩ | ⟨_, a, ha, h, _⟩
    · cases h
    · rw [hf.f4] at ha
      cases ha
      exact absurd h (by decide)
  · simp [Counted, hs, RetroCounted, hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    inOfficeAtApplication := some false
    exit := some (.actual 19881231)
    appliedOn := some 19890329 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C89Gu8837
