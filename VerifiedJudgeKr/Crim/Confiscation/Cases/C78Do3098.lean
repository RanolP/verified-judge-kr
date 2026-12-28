import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1979-04-10 선고 78도3098 (특정범죄가중처벌등에관한법률위반·관세법위반)

원문: precedent-kr `형사/대법원/대법원_1979-04-10_78도3098.md` (sha256 `6b6d4d29f8997b97…`).
문장 대장: `docs/confisc48/ledger/78도3098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C78Do3098

namespace I1

/-!
## 쟁점 78도3098-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s15] 원문: "위 추징에 한하여서만 그 선고를 유예하였음은 위 추징의 선고유예에 관한 법리를 오해하여 그 법률 적용을 잘못한 위법을 저질렀다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: suspend_with_main
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주형은 징역형의 집행유예와 벌금형을 선고하면서" -/
  f1 : w.mainSuspended = some false

theorem holding (w : World) (hf : Findings w) : ¬ SuspensionOk w := by
  simp [SuspensionOk, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainSuspended := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C78Do3098
