import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1984-02-14 선고 83누575 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-02-14_83누575.md` (sha256 `01e3fbf8bf9ef617…`).
문장 대장: `docs/pit88/ledger/83누575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu575

namespace I1

/-!
## 쟁점 83누575-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s14] 원문: "같은 취지의 원심판결은 정당"

이 판결이 스스로 세운 법리로 증명함: trust_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "편의상 원고앞으로 소유권이전등기를 하여 두었던 것이고 1979.2.8 원고로부터 위 유성수 앞으로의 소유권이전등기를 한 것은 신탁해지로 실질적 소유자인 위 유성수에게 그 부동산을 되돌려 주기 위한 것" -/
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

end VJK.PIT.Transfer.Cases.C83Nu575
