import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 1992-10-23 선고 92누2844 (영업허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-10-23_92누2844.md` (sha256 `f4f216946f3edaf6…`).
문장 대장: `docs/admproc21/ledger/92누2844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C92Nu2844

namespace I1

/-!
## 쟁점 92누2844-1 — 보정용

법원의 결론: 이 쟁점의 결론을 내지 않았다(심리 미진 파기환송, 판단하지 않음)
[s9] 원문: "그 청문서가 청문일 5일 전에 원고에게 도달되었다는 이유만으로 이 사건 처분은 적법한 청문절차를 거치지 아니한 위법이 있어 취소를 면할 수 없다고 하였으니 이는 청문제도에 관한 법리를 오해한 것이라 할 것이므로"

**미증명** (court_undetermined): 대법원은 도달기간을 어겼다는 이유만으로 위법하다고 할 수 없다는 법리를 세워 파기했을 뿐, 원고가 기간에 이의하지 않았는지(w.attendedNoObjection)와 충분히 변명했는지(w.defended)를 인정하지 않아 하자가 치유되었다는 결론은 내지 않았다. ‘청문일 5일 전 도달’은 날짜가 없어 어휘로 옮기지 못한다. 청문을 했으므로 의견제출 누락은 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 청문일에 원고가 출석하여 청문에 응한 사실" -/
  f1 : w.hearingHeld = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ OpinionLacking w := by
  intro h
  have := h.2.2.2
  simp [hf.f1] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hearingHeld := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C92Nu2844
