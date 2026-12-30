import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 광주고등법원 2020-05-08 선고 2019누12509 (육아휴직급여부지급처분취소)

원문: precedent-kr `일반행정/하급심/광주고등법원_2020-05-08_2019누12509.md` (sha256 `633d6aced7b46a53…`).
문장 대장: `docs/empins70/ledger/2019누12509.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2019Nu12509

namespace I1

/-!
## 쟁점 2019누12509-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s40] 원문: "원고의 육아휴직급여 신청을 거부한 이 사건 거부처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: aggregate30
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "육아휴직급여를 신청하였는데" -/
  f1 : w.program = .childcare
  /-- [s12] 원문: "육아휴직급여를 지급하지 아니한다는 결정" -/
  f2 : w.measure = .denyChildcare
  /-- [s12] 원문: "육아휴직을 30일 이상 부여받지 못하였음을 이유로" -/
  f3 : w.denyReason = some .shortLeave
  /-- [s11] 원문: "동일한 자녀에 대하여 2019. 2. 18.부터 2019. 3. 17.까지 28일간, 2019. 4. 9.부터 2019. 4. 10.까지 2일간 육아휴직을 1회 분할하여 사용하였다" -/
  f4 : w.leaves = some [(20190218, 20190317), (20190409, 20190410)]

theorem holding (w : World) (hf : Findings w) : NoGround w := by
  simp only [NoGround, hf.f2, hf.f3]
  exact ⟨_, 30, hf.f4, rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .childcare
    measure := .denyChildcare
    denyReason := some .shortLeave
    leaves := some [(20190218, 20190317), (20190409, 20190410)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2019Nu12509
