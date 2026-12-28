import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2008-08-21 선고 2007두18314 (유족연금신청거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-08-21_2007두18314.md` (sha256 `34148ae121f7a307…`).
문장 대장: `docs/opens65/ledger/2007두18314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2007Du18314

namespace I1

/-!
## 쟁점 2007두18314-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s12] 원문: "원고의 유족연금수급권은 소외인이 사망하여 급여의 사유가 발생한 때로부터 5년이 경과함으로써 이미 시효로 인하여 소멸하였다고 판단한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: accrual_survivor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "유족연금의 지급을 청구한 사실" -/
  f1 : w.right = some (.abstract .survivor)
  /-- [s12] 원문: "소외인이 1990. 4. 7. 사망하였음에도" -/
  f2 : w.diedOn = some 19900407
  /-- [s12] 원문: "원고가 2006. 5. 19. 피고에게 유족연금의 지급을 청구한 사실" -/
  f3 : w.acts = some [.claim 20060519]

theorem holding (w : World) (hf : Findings w) : Expired w := by
  have hd := hf.f3
  refine ⟨19900407, by simp [AccruedOn, hf.f1, hf.f2], _, hd, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, ?_⟩
  intro x hx e he
  simp at hx
  subst hx
  simp [Act.exerciseDate] at he
  subst he
  simp [Late, fiveYearsAfter]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .survivor)
    diedOn := some 19900407
    acts := some [.claim 20060519] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2007Du18314
