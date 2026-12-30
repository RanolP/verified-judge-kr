import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2022-06-30 선고 2022두35008 (계고처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2022-06-30_2022두35008.md` (sha256 `00daa84e3e59a210…`).
문장 대장: `docs/admproc21/ledger/2022두35008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2022Du35008

namespace I1

/-!
## 쟁점 2022두35008-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s11] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 사전통지가 적법하려면 통지에 흠이 없고(noticeFlaw) 의견제출기한이 맞아야 하는데, 판결문은 통지서의 그 밖의 기재, 통지일, 기한을 적지 않았다. 의견제출의 기회를 주었다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 처분 중 원상회복명령" -/
  f1 : w.act = .command
  /-- [s10] 원문: "원고에게" -/
  f2 : w.person = .addressee
  /-- [s10] 원문: "피고의 사전통지가 이 사건 처분 전에 원고에게 적법하게 송달되었다" -/
  f3 : w.noticed = true
  /-- [s10] 원문: "의견을 진술할 수 있다는 취지의 내용이 기재된 피고의 사전통지가 이 사건 처분 전에 원고에게 적법하게 송달되었다" -/
  f4 : w.opinionChance = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noticed = true ∧ ¬ OpinionLacking w := by
  refine ⟨hf.f3, ?_⟩
  rintro ⟨_, _, h, _⟩
  simp [hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticed := true
    opinionChance := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2022Du35008
