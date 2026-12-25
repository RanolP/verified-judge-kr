import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-02-14 선고 2007도8155 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2008-02-14_2007도8155.md` (sha256 `2028ef853cc5bf05…`).
문장 대장: `docs/defamation/ledger/2007도8155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do8155

namespace I1

/-!
## 쟁점 2007도8155-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진·절차 위법 등으로 파기환송)
[s10] 원문: "원심으로서는 피고인과 ○○이 위 대화를 하게 된 경위, ○○과 피고인 및 피해자 사이의 관계, 그 대화 당시의 상황, 위 대화 이후 ○○의 태도 등 제반 사정에 관하여 나아가 심리한 다음, 과연 ○○이 피고인으로부터 들은 내용을 불특정 또는 다수인에게 전파할 가능성이 있는지 여부에 대하여 검토하여 공연성의 존부를 판단하였어야 할 것이다."

**미증명** (court_undetermined): 전파가능성을 심리하지 않았다는 이유로 파기환송했고 공연성의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "○○과 사이에 일대일로 대화하면서" -/
  f1 : w.reach = some .few
  /-- [s9] 원문: "인터넷 블로그의 비공개 대화방에서" -/
  f2 : w.medium = some .internet

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    medium := some .internet }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do8155
