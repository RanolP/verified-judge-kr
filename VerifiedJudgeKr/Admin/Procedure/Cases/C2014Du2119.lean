import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2018-07-11 선고 2014두2119 (경고처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-07-11_2014두2119.md` (sha256 `1e29dd53e556f5b6…`).
문장 대장: `docs/admproc21/ledger/2014두2119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Du2119

namespace I1

/-!
## 쟁점 2014두2119-1 — hold-out(사후 검증)

법원의 결론: 사전통지(제21조) 절차를 어기지 않았다
[s19] 원문: "처분의 사전통지에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_conflict): 원심은 조사 과정에서 의견을 말할 기회를 준 뒤 처분했으므로 사전통지를 생략할 수 있고 그 하자도 경미해 취소사유가 아니라고 했고, 대법원이 수긍했다. 규칙은 사전통지 이전의 진술 기회를 예외로 보지 않으므로(2016두63224의 법리) 생략 사유가 없고 통지가 없었다는 쪽을 증명한다. 처분이 권익을 제한하는지와 처분일은 본문에 없어 위법까지 증명되지는 않는다. 경미한 하자는 취소사유가 아니라는 부분은 하자의 효과여서 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고가 이 사건 처분에 앞서 원고들을 조사하며" -/
  f1 : w.person = .addressee
  /-- [s15] 원문: "‘중도매인이 다른 중도매인의 거래 참가를 방해하는 행위’" -/
  f2 : w.subject = .general
  /-- [s18] 원문: "사전통지를 하지 않은 하자" -/
  f3 : w.noticed = false
  /-- [s18] 원문: "원고들을 조사하며 위반행위에 관하여 의견을 진술할 수 있는 기회를 부여한 후 상당한 기간이 지나고 나서 이 사건 처분을 하였으므로" -/
  f4 : w.grounds = [.admitted]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NoticeExcused w ∧ ¬ NoticeDone w := by
  constructor
  · rintro ⟨g, hg, h⟩
    simp [hf.f4] at hg
    subst hg
    exact h
  · intro h
    simp [NoticeDone, hf.f3] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2014Du2119
