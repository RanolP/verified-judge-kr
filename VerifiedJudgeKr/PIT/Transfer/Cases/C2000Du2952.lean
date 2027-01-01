import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2001-06-15 선고 2000두2952 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-15_2000두2952.md` (sha256 `589de61f8cfb7f86…`).
문장 대장: `docs/pit88/ledger/2000두2952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2000Du2952

namespace I1

/-!
## 쟁점 2000두2952-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s16] 원문: "원심이 재심대상판결에서는 전혀 쟁점이 되지 아니하였던 명의신탁에 관한 원고의 주장을 받아들여 이 사건 토지의 이전을 유상양도로 볼 수 없다고 한 것이 재심에서의 심리범위를 벗어난 것이라고 할 수 없을 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "명의신탁을 해지하기로 마음먹은 소외 1이 편법으로 의제자백 판결을 이용하여 이 사건 토지의 소유명의를 환원" -/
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

end VJK.PIT.Transfer.Cases.C2000Du2952
