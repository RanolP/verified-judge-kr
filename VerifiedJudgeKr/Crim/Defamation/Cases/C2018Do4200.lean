import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2018-06-15 선고 2018도4200 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2018-06-15_2018도4200.md` (sha256 `ce9764c3ede81642…`).
문장 대장: `docs/defamation/ledger/2018도4200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2018Do4200

namespace I1

/-!
## 쟁점 2018도4200-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s28] 원문: "따라서 원심판단에는 명예훼손죄에서의 고의와 공연성 또는 전파가능성에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: rumor_check
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "공소외인을 불러 단둘이 이야기를 하였던 점" -/
  f1 : w.reach = some .few
  /-- [s22] 원문: "소문을 듣고 납품업체 직원인 공소외인을 불러 그 소문의 진위를 확인하면서 공소외인도 그와 같은 입점비를 피해자에게 주었는지 질문" -/
  f2 : w.askedToVerify
  /-- [s19] 원문: "“다 알고 물어보는 것이니 정확히 답하라, 피해자가 여러 업체로부터 뒷돈을 받아서 조사 중이니 솔직히 답하라.”라며 질문을 계속하였다" -/
  f3 : w.saidWhileAsking

theorem holding (w : World) (hf : Findings w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, G307False, Base, Core, DefameIntent, QuestionTalk, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    askedToVerify := True
    saidWhileAsking := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2018Do4200
