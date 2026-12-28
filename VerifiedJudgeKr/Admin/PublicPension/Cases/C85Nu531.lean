import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1985-12-24 선고 85누531 (퇴직급여추가지급청구부결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1985-12-24_85누531.md` (sha256 `e5cd7e2a182ca41b…`).
문장 대장: `docs/opens65/ledger/85누531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C85Nu531

namespace I1

/-!
## 쟁점 85누531-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s11] 원문: "이 날부터 시행된 위 공무원연금법 개정 법률의 적용대상이 될 수 없음에도"

이 판결이 스스로 세운 법리로 증명함: exit_at_midnight
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고의 육군사병 복무기간(1974.10.2 부터 1977.8.23 까지)" -/
  f1 : w.service = some .conscript
  /-- [s7] 원문: "1983.1.1자로 의원면직되면서" -/
  f2 : w.exit = some (.actual 19830101)
  /-- [s7] 원문: "육군사병 복무기간(1974.10.2 부터 1977.8.23 까지)이 산입되지 아니한 위 필기원으로서의 재직기간만을 기준으로" -/
  f3 : w.conscriptInPrior = some false

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  intro h
  simp [Counted, ConscriptCounted, hf.f1, hf.f2, hf.f3, Exit.date] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .conscript
    exit := some (.actual 19830101)
    conscriptInPrior := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C85Nu531
