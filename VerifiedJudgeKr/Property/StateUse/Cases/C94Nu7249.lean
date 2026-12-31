import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1994-12-27 선고 94누7249 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-12-27_94누7249.md` (sha256 `3c4693cc808b16f9…`).
문장 대장: `docs/stateprop72/ledger/94누7249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C94Nu7249

namespace I1

/-!
## 쟁점 94누7249-1 — 검증용(사후 검증)

법원의 결론: 점유를 시작한 해여서 전년도에 납부할 변상금이 없으므로 조례의 감액조정을 하지 않는다
[s9] 원문: "위 조례 제23조의 2의 규정을 적용하여 감액조정하여야 한다는 원고의 주장을 배척한 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: first_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 조례 제23조의 2의 규정을 적용하여 감액조정하여야 한다는" -/
  f1 : w.seoulAdjustClause = true
  /-- [s9] 원문: "1991. 6. 1.경부터 계속 사용함으로써" -/
  f2 : w.useFrom = some 19910601
  /-- [s9] 원문: "이 사건 1991년도 변상금부과처분" -/
  f3 : w.chargedYear = some 1991

theorem holding (w : World) (hf : Findings w) : FirstYearUnadjusted w := by
  exact ⟨hf.f1, 19910601, 1991, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    seoulAdjustClause := true
    useFrom := some 19910601
    chargedYear := some 1991 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C94Nu7249
