import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2007-07-26 선고 2005두14561 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-07-26_2005두14561.md` (sha256 `0482f69df24faa2c…`).
문장 대장: `docs/pit80/ledger/2005두14561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2005Du14561

namespace I1

/-!
## 쟁점 2005두14561-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s16] 원문: "피고의 부과처분이 위법하다고 본 원심의 결론은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: mixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "신고한 각 사업연도의 매출액에 관하여는 실지조사하여" -/
  f1 : w.sameObjectPartActual = true
  /-- [s13] 원문: "매출누락액에 관하여는 당해 사업연도의 매매총이익률을 적용하여 추계하고" -/
  f2 : w.sameObjectPartEstimated = true

theorem holding (w : World) (hf : Findings w) : Mixed w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameObjectPartActual := true
    sameObjectPartEstimated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C2005Du14561
