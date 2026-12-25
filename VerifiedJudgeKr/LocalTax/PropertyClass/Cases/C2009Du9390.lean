import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2011-09-08 선고 2009두9390 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-08_2009두9390.md` (sha256 `49a104567f7be68c…`).
문장 대장: `docs/ltx106/ledger/2009두9390.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2009Du9390

namespace I1

/-!
## 쟁점 2009두9390-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s12] 원문: "원심의 이러한 판단은 그 논거에 다소 미흡한 점은 있지만 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: repair_not_factory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물에서 자동차종합수리업을 영위하다가 2008. 11. 17.경에야 비로소 자동차 개조·재생업을 추가로 영위한 사실" -/
  f1 : w.buildingUse = some .autoRepairOnly
  /-- [s11] 원문: "2006년분 재산세 과세기준일인 2006. 6. 1." -/
  f2 : w.taxDate = 20060601

theorem holding (w : World) (hf : Findings w) : ¬ SepFactory w := by
  intro ⟨h, _⟩
  rw [hf.f1] at h; simp at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    buildingUse := some .autoRepairOnly
    taxDate := 20060601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2009Du9390
