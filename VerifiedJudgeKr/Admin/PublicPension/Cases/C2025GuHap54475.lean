import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울행정법원 2025-11-13 선고 2025구합54475 (퇴직연금및퇴직수당부지급처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2025-11-13_2025구합54475.md` (sha256 `84b485b36eabbad5…`).
문장 대장: `docs/opens65/ledger/2025구합54475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2025GuHap54475

namespace I1

/-!
## 쟁점 2025구합54475-1 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다고 할 수 없다
[s36] 원문: "이 사건 처분 중 퇴직연금 지급거부 부분은 공무원연금법 제88조 제1항의 소멸시효 기산점을 오해한 결과이므로 위법하다"

이 판결이 스스로 세운 법리로 증명함: accrual_pension_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2028년 7월부터 지급 개시되는 퇴직연금액" -/
  f1 : w.right = some (.abstract .pension)
  /-- [s9] 원문: "원고(1970. 7. 15.생)는 1994. 9. 1. 초등학교 교사로 최초 임용되었고" -/
  f2 : w.bornOn = some 19700715 ∧ w.hiredOn = some 19940901
  /-- [s15] 원문: "원고는 2024. 5. 2. 피고에게 퇴직급여(퇴직연금 및 퇴직수당) 지급 청구서를 제출하였는데" -/
  f3 : w.acts = some [.claim 20240502]
  /-- [s9] 원문: "약 23년간 교사로 재직하고서 2017. 2. 28. 자로 명예퇴직하였다" -/
  f4 : w.exit = some (.actual 20170228)

theorem holding (w : World) (hf : Findings w) : ¬ Expired w := by
  rintro ⟨a, hacc, as, has, _, h⟩
  simp only [AccruedOn, hf.f1, PensionStart] at hacc
  obtain ⟨b, h', e, hb, _, _, _, _, _, _, rfl⟩ := hacc
  rw [hf.f2.1] at hb; cases hb
  rw [hf.f3] at has
  cases has
  exact absurd (h (.claim 20240502) (by simp) 20240502 rfl) (by simp [Late, fiveYearsAfter])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .pension)
    bornOn := some 19700715
    hiredOn := some 19940901
    exit := some (.actual 20170228)
    acts := some [.claim 20240502] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025구합54475-2 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다고 할 수 없다
[s40] 원문: "피고가 원고에게 소멸시효 완성을 이유로 퇴직수당 지급을 거부하는 것은 신의성실원칙에 반하는 권리남용으로서 허용될 수 없다고 보아야 한다"

**미증명** (other): 순환: 시효기간의 경과는 사실에서 나오지만, 시효 주장이 권리남용이라는 결론은 법원이 다툰 점에 대해 내린 평가(w.abuse)를 받아야만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "퇴직급여(퇴직연금 및 퇴직수당) 지급 청구서를 제출하였는데" -/
  f1 : w.right = some (.abstract .onExit)
  /-- [s9] 원문: "2017. 2. 28. 자로 명예퇴직하였다" -/
  f2 : w.exit = some (.actual 20170228)
  /-- [s39] 원문: "퇴직일부터 7년 이상 경과한 2024. 5. 2.에서야 비로소 피고에게 퇴직수당 지급 신청을 하였으므로" -/
  f3 : w.acts = some [.claim 20240502]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .onExit)
    exit := some (.actual 20170228)
    acts := some [.claim 20240502] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2025GuHap54475
