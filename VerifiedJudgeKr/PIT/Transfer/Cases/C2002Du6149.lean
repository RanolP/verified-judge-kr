import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2004-06-11 선고 2002두6149 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-06-11_2002두6149.md` (sha256 `094a68253851e8d3…`).
문장 대장: `docs/pit88/ledger/2002두6149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2002Du6149

namespace I1

/-!
## 쟁점 2002두6149-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s8] 원문: "원심의 사실인정과 판단은 옳은 것으로 수긍"

이 판결이 스스로 세운 법리로 증명함: replotting
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "조합은 1998. 7. 7. 원고에 대하여 이 사건 아파트와 상가를 분양하는 등의 내용이 담긴 분양처분을 고시하고, 원고는 같은 해 8. 4. 그 소유권보존등기를 마쳤는데" -/
  f1 : w.form = some .redevelopmentAllotment

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .redevelopmentAllotment }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2002Du6149
