import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1983-09-13 선고 83누289 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-09-13_83누289.md` (sha256 `e040e13472aa153a…`).
문장 대장: `docs/pit88/ledger/83누289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu289

namespace I1

/-!
## 쟁점 83누289-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "이를 재산의 양도라고 볼 수 없다는 취지로 판단한 조치를 수긍"

이 판결이 스스로 세운 법리로 증명함: security_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "대여금채권의 담보로서 동인소유의 본건 부동산에 관하여 1979.6.18 매매를 원인으로 한 원고 명의의 소유권이전등기를 경료하였다가 그 채무원리금을 수령하고 동 담보를 해제하여 위 부동산에 대한 소유권이전등기 소요서류를 교부한바" -/
  f1 : w.form = some .securityReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu289
