import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1991-05-14 선고 90누9872 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-14_90누9872.md` (sha256 `4010a961ec4ddc97…`).
문장 대장: `docs/pit88/ledger/90누9872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C90Nu9872

namespace I1

/-!
## 쟁점 90누9872-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s8] 원문: "위와 같은 원심의 사실인정과 판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 소외 1이 1987.경 원고 등을 상대로 신탁해지를 원인으로 한 소유권이전등기청구소송을 제기하여 승소판결을 받아 그 확정판결에 기하여 이 사건 각 지분소유권이전등기가 경료된 사실" -/
  f1 : w.form = some .trustReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .trustReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C90Nu9872
