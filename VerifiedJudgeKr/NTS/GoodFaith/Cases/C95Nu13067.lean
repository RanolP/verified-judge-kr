import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-07-09 선고 95누13067 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-07-09_95누13067.md` (sha256 `aa697983b5b95248…`).
문장 대장: `docs/nts15/ledger/95누13067.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu13067

namespace I1

/-!
## 쟁점 95누13067-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "소급과세 금지원칙에 위배됨을 전제로 하는 논지는 이유 없다"

이 판결이 스스로 세운 법리로 증명함: period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고 법인의 1990년 사업연도 법인세" -/
  f1 : w.tax = some .corporate
  /-- [s16] 원문: "1990. 10. 31.까지인" -/
  f2 : w.periodEnd = some 19901031
  /-- [s16] 원문: "1990. 4. 4. 재무부령 제1818호로 개정되어 같은 날부터 시행된" -/
  f3 : w.effectiveFrom = some 19900404

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  exact no_retro_of_dates w 19901031 19900404 (by simp [completion, Tax.kind, hf.f1, hf.f2]) hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    periodEnd := some 19901031
    effectiveFrom := some 19900404 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu13067
