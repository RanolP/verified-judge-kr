import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-07-09 선고 85누144 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-09_85누144.md` (sha256 `1e9a73130ffb21d8…`).
문장 대장: `docs/pit88/ledger/85누144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu144

namespace I1

/-!
## 쟁점 85누144-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "원심의 위 인정판단은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "편의상 위 조합의 대표자들인 원고들 소유명의로, 신탁하여 소유권이전등기를 경료하였다가 위 정창영은 위 명의신탁을 해지하고, 그 투자분에 속하는 위 상암동 794, 대 2716평방미터에 대한 원고들의 2178/2716지분에 관하여 1981.12.22자 매매를 원인으로 하여, 같은달 29자로 동인명의로 지분권이전등기를 마치고 또 조합원인 소외 김 명진 외 3인은 위 조합에서 탈퇴하여 그들 지분 4/100에 해당하는 621평방미터 즉 상암동269의 2, 대 1650평방미터, 같은동 269의 6, 대 213평방미터, 같은동 269의 7, 대 279평방미터의 각 621/2142지분(기록에 의하면 원심판결 기재의 621평은 621평방미터의 오기이고 상암동 269의 2, 대1650평방미터의 기재가 누락되었음이 뚜렷하다)을 1980.5.10자 매매를 원인으로하여 위 김 명진 명의로 소유권이전등기가 마쳐진 사실" -/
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

end VJK.PIT.Transfer.Cases.C85Nu144
