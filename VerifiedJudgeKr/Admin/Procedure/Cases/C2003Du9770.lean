import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2004-10-28 선고 2003두9770 (공사중지명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-10-28_2003두9770.md` (sha256 `f4ee389de6414b8e…`).
문장 대장: `docs/admproc21/ledger/2003두9770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2003Du9770

namespace I1

/-!
## 쟁점 2003두9770-1 — 보정용

법원의 결론: 이 쟁점의 결론을 내지 않았다(심리 미진 파기환송, 판단하지 않음)
[s20] 원문: "예외적인 사유에 해당하는지 여부를 심리한 다음 이 사건 처분이 절차적으로 적법한지 여부를 판단하였어야 함에도"

**미증명** (court_undetermined): 사전통지와 의견제출 기회를 주지 않은 사실은 인정했으나 예외 사유가 있는지를 심리하라고 파기환송했다. 본문은 처분의 내용과 날짜도 적지 않았다(공사중지명령이라는 것은 사건명에만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고가 이 사건 처분을 하기 전에 원고들에게 사전통지를 하거나 의견제출의 기회를 주지 아니하였음을 알 수 있으므로" -/
  f1 : w.noticed = false
  /-- [s20] 원문: "사전통지를 하거나 의견제출의 기회를 주지 아니하였음을 알 수 있으므로" -/
  f2 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NoticeDone w ∧ w.opinionChance = false := by
  refine ⟨?_, hf.f2⟩
  intro h; simp [NoticeDone, hf.f1] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2003Du9770
