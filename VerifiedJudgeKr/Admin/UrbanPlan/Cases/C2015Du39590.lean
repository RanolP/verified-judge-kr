import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2015-07-09 선고 2015두39590 (건축허가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-07-09_2015두39590.md` (sha256 `0d2b8a6c11c2ddb5…`).
문장 대장: `docs/plan48/ledger/2015두39590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2015Du39590

namespace I1

/-!
## 쟁점 2015두39590-1 — 검증용(사후 검증)

법원의 결론: 도시계획시설사업의 시행자가 아니다
[s22] 원문: "이 사건 지구계획 승인에 의하여 엘에스디 또는 피고 참가인에 대한 도시계획시설사업 시행자 지정·실시계획인가가 의제되지 않는다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: deemed_status_not_inherited
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "에스에이치공사로부터 이 사건 주차장용지를 분양받은 후" -/
  f1 : w.statusBasis = some .landPurchase

theorem holding (w : World) (hf : Findings w) : ¬ StatusByBasis w := by
  rintro ⟨h, _⟩
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statusBasis := some .landPurchase }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두39590-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하다
[s34] 원문: "이 사건 건물이 국토계획법상 도시계획시설의 요건을 충족하지 못한다고 보아 이 사건 처분이 위법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 순환: 시설 기준에 맞는지(`planFits`)가 다툰 점이고 s34는 그 결론이다. 부대시설·편익시설에 해당하는지를 가리는 규칙(s31)이 없고, 건물의 용도별 면적 비율(s19)을 옮길 어휘도 없다. 처분의 형식도 실시계획 인가가 아니라 이를 의제하는 건축허가다.
-/

end I2

end VJK.Admin.UrbanPlan.Cases.C2015Du39590
