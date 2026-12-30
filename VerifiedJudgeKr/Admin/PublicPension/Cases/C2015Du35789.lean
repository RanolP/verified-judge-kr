import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2017-02-15 선고 2015두35789 (재직기간합산불승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-02-15_2015두35789.md` (sha256 `f805f411c54243c3…`).
문장 대장: `docs/opens65/ledger/2015두35789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2015Du35789

namespace I1

/-!
## 쟁점 2015두35789-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s10] 원문: "재직기간 합산신청을 할 수 있는 사람은 신청 당시 공무원의 자격을 가지고 있는 재직 중의 자를 의미한다고 판단한 것은 정당하고"

**미증명** (no_facts): 원고가 합산을 신청할 때 재직 중이 아니었다는 사실(퇴직일이나 신청일)을 말하는 구절이 없다. 대법원은 재직 중인 공무원만 신청할 수 있다는 법리와 원심이 정당하다는 결론만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 재직기간합산 거부처분" -/
  f1 : w.service = some .prior

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두35789-2 — 보정용

법원의 결론: 급여를 받을 권리가 시효로 소멸했다
[s16] 원문: "원고의 퇴직급여를 받을 권리는 시효로 소멸하였다고 판단하였다"

**미증명** (no_facts): 원고가 퇴직급여를 청구한 날을 말하는 구절이 없고 퇴직 연도도 가려져 있어 5년이 지났는지 계산할 수 없다. 2014. 9. 11.은 거부처분일이지 청구일이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 19○○. 8. 31. 사법연수생의 지위를 상실하고" -/
  f1 : ∃ d, w.statusLostOn = some d ∧ d / 1000000 = 19 ∧ d % 10000 = 831

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "사법연수원 재직기간에 대한 퇴직급여를 받을 권리가 발생한 이상, 그 권리는 급여의 사유가 발생한 퇴직일로부터 5년간 행사하지 않으면" -/
  a1 : w.right = some (.abstract .onExit)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    right := some (.abstract .onExit)
    statusLostOn := some 19790831 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2015Du35789
