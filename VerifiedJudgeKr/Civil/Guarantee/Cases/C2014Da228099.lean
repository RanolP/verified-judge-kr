import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2015-07-23 선고 2014다228099 (기타(금전))

원문: precedent-kr `민사/대법원/대법원_2015-07-23_2014다228099.md` (sha256 `00a5299679ee4cbb…`).
문장 대장: `docs/guar428/ledger/2014다228099.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2014Da228099

namespace I1

/-!
## 쟁점 2014다228099-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s11] 원문: "원심이 중재판정과 달리 피고의 보증채무를 감축하지 아니하고"

이 판결이 스스로 세운 법리로 증명함: ruling_not_bind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고와 소외 회사 사이의 중재판정" -/
  f1 : w.ruling = some .creditorDebtor

theorem holding (w : World) (hf : Findings w) : ¬ RulingBinds w := by
  intro h
  unfold RulingBinds at h
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ruling := some .creditorDebtor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2014Da228099
