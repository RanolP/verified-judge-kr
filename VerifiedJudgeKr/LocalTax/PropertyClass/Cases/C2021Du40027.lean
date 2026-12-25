import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2023-09-14 선고 2021두40027 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-09-14_2021두40027.md` (sha256 `267c0357f18f7929…`).
문장 대장: `docs/ltx106/ledger/2021두40027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2021Du40027

namespace I1

/-!
## 쟁점 2021두40027-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s21] 원문: "집단에너지사업자인 나래에너지와 위례에너지가 이 사건 규정의 전기사업자에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: electricity_act_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "집단에너지사업법에 따라 집단에너지사업의 허가를 받고" -/
  f1 : w.powerLicence = some .collectiveEnergyActDeemed

theorem holding (w : World) (hf : Findings w) : ¬ SepPower w := by
  intro ⟨h, _⟩
  rw [hf.f1] at h; simp at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    powerLicence := some .collectiveEnergyActDeemed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2021Du40027
