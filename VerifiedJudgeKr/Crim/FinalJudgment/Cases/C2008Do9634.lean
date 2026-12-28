import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2009-08-20 선고 2008도9634 (특정범죄가중처벌등에관한법률위반(허위세금계산서교부등))

원문: precedent-kr `형사/대법원/대법원_2009-08-20_2008도9634.md` (sha256 `8d81c228d9be3035…`).
문장 대장: `docs/jeop326/ledger/2008도9634.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2008Do9634

namespace I1

/-!
## 쟁점 2008도9634-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s13] 원문: "이에 대하여 다시 공소를 제기한 것은 적법하다고 할 것이어서"

**미증명** (no_facts): 순환: 새 증거가 "다른 중요한 증거"(더하면 충분히 유죄의 확신을 가질 정도)에 해당하는지가 상고이유로 다툰 점이고, 그 판단(s13)을 convincing의 전제로 받으면 결론을 되풀이한다. 판결문에는 증거가 새로 발견되었다는 사실만 있고 증거의 내용은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2007. 8. 24. 검사의 공소취소로 인하여 공소기각결정이 확정된 사실" -/
  f1 : w.withdrawalFinal = some true
  /-- [s12] 원문: "위 공소 취소가 있은 후에 위 매출처별세금계산서합계표에 기재된 내용 중 위 ‘△△△△△’ 부분을 포함한 나머지 11개 매출처에 대한 부분이 허위 기재되었다는 사실에 관한 증거가 새로 발견되었고" -/
  f2 : w.newEvidenceFound = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReindictBar w → ¬ w.convincing := by
  intro h
  have h3 := h.2.2
  simpa [hf.f2] using h3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    withdrawalFinal := some true
    newEvidenceFound := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2008Do9634
