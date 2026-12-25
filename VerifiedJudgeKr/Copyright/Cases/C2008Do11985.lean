import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2009-06-25 선고 2008도11985 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2009-06-25_2008도11985.md` (sha256 `43b84c793702d13d…`).
문장 대장: `docs/copyright/ledger/2008도11985.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2008Do11985

namespace I1

/-!
## 쟁점 2008도11985-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s9] 원문: "유죄로 판단한 조치는 정당하고"

**미증명** (no_facts): 다툼은 편집음악CD의 편집저작물 창작성이다. 소재의 선택·배열이 어떠했는지의 사실이 없고 "편집저작권을 침해"라는 결론 판단뿐이다. 빠진 사실: 음반에 실린 곡의 선택·배열 방식.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피해자가 제작한 편집음악씨디(CD)를 그대로 복제하여 판매" -/
  f1 : w.copiedAndDistributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .reproduction ∧ Uses w .distribution := by
  exact ⟨.copied hf.f1, .distributed hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2008Do11985
