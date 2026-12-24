import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2010-05-27 선고 2007두23309 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-27_2007두23309.md` (sha256 `3841dfb4a19e6bb0…`).
문장 대장: `docs/cit34/ledger/2007두23309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2007Du23309

namespace I2

/-!
## 쟁점 2007두23309-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s33] 원문: "업무무관 가지급금에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써"

이 판결이 스스로 세운 법리로 증명함: delayed_collection
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고가 정당한 사유 없이 공사대금 등의 회수를 지연하였다고 보기 어렵다" -/
  a1 : w.delayJustified

theorem holding (w : World) (ha : Assessments w) : ¬ AdvanceExcluded w := by
  intro h
  exact h.2.2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delayJustified := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2007두23309-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s30] 원문: "업무와 무관하다고 단정할 수 없다"

**미증명** (court_undetermined): 대여금의 업무관련성은 환송 후 심리에 맡겨졌다.
-/

end I3

end VJK.CIT.BadDebt.Cases.C2007Du23309
