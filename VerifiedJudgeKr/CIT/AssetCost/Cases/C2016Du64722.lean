import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2017-07-11 선고 2016두64722 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2016두64722.md` (sha256 `5e0034e61b28ae7a…`).
문장 대장: `docs/cit41/ledger/2016두64722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2016Du64722

namespace I1

/-!
## 쟁점 2016두64722-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s22] 원문: "원심의 이러한 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "1992. 12. 9. 토지 취득 당시의 매입가액" -/
  f1 : w.method = .purchase
  /-- [s21] 원문: "1992. 12. 9." -/
  f2 : w.acqDate = some 19921209
  /-- [s21] 원문: "과거 비영리사업에 사용한 기간 동안의 평가차익" -/
  f3 : w.revalued = true

theorem holding (w : World) (hf : Findings w) : RevaluationIgnored w := by
  exact ⟨hf.f3, by simp [basis, hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .purchase
    acqDate := some 19921209
    revalued := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2016Du64722
