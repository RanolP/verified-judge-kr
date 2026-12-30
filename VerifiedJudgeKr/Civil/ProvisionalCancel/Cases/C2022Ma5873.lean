import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2022-09-29 선고 2022마5873 (간접강제)

원문: precedent-kr `민사/대법원/대법원_2022-09-29_2022마5873.md` (sha256 `15d0673e85576e37…`).
문장 대장: `docs/prov288/ledger/2022마5873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2022Ma5873

namespace I1

/-!
## 쟁점 2022마5873-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s10] 원문: "민사집행법 제292조 제2항, 제301조가 정하는 집행기간의 제한을 받지 않는다"

**미증명** (court_undetermined): 집행기간 제한이 없다는 말은 법리 설시(s10)에만 있고, 이 사건 신청은 집행문이 없다는 이유로 부적법하다고 했다(s11). 이 사건에서 집행기간을 넘겼는지를 판단한 것이 아니다. 규칙으로는 화해권고결정이라는 사실에서 ¬ ExecLate가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "보전처분 절차에서 이루어진 화해권고결정에 기초하여 강제집행을 신청하면서" -/
  f1 : w.basis = some .settlement

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.basis = some .settlement ∧ ¬ ExecLate w := by
  exact ⟨hf.f1, by simp [ExecLate, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .settlement }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2022Ma5873
