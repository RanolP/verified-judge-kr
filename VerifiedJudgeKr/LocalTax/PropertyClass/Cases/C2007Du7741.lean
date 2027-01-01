import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2009-10-29 선고 2007두7741 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2007두7741.md` (sha256 `74697707aee360f2…`).
문장 대장: `docs/ltx106/ledger/2007두7741.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2007Du7741

namespace I1

/-!
## 쟁점 2007두7741-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s11] 원문: "이 사건 각 토지는 종합합산과세대상에 해당한다고 판단하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 각 건물의 시가표준액이 그 부속토지인 이 사건 각 토지의 시가표준액의 3%에 미달하는 이상" -/
  f1 : w.ratioBelowPct = some 3
  /-- [s11] 원문: "이 사건 과세기준일인 2004. 6. 1." -/
  f2 : w.taxDate = 20040601

theorem holding (w : World) (hf : Findings w) : ¬ w.otherClass → GeneralAgg [.building] w := by
  refine generalAgg_one ?_
  intro h
  exact h.2.1 ⟨3, hf.f1, by simp [ratioThreshold, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ratioBelowPct := some 3
    taxDate := 20040601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2007Du7741
