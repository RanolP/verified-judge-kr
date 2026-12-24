import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2010-05-27 선고 2007두23309 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두23309.md` (sha256 `3841dfb4a19e6bb0…`).
문장 대장: `docs/cit28/ledger/2007두23309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2007Du23309

namespace I1

/-!
## 쟁점 2007두23309-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s30] 원문: "업무와 무관하다고 단정할 수 없다"

**미증명** (court_undetermined): 대법원은 수주 과정의 대여로 볼 여지가 있어 업무무관이라 단정할 수 없다며 파기환송했다. 업무관련성 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "화양건업에게 이 사건 이주비용 등을 대여한 것" -/
  f1 : w.pay = .lending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .lending }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두23309-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s32] 원문: "원고가 정당한 사유 없이 공사대금 등의 회수를 지연하였다고 보기 어렵다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "미회수 공사대금 전액" -/
  f1 : w.pay = .uncollected

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "화양건업의 변제자력을 넘는 부분에 대해서까지 원고가 정당한 사유 없이 공사대금 등의 회수를 지연하였다고 보기 어렵다" -/
  a1 : w.delayJustified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LoanTarget w := by
  intro h
  exact (by simp [LendingLike, hf.f1, ha.a1] : ¬ LendingLike w) h.1.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected
    delayJustified := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2007Du23309
