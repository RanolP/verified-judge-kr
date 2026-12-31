import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-09-08 선고 2005두50 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2005두50.md` (sha256 `fefb4fc43494e3c9…`).
원심: 부산고등법원 2004-12-03 선고 2004누305, precedent-kr `일반행정/하급심/부산고등법원_2004-12-03_2004누305.md` (sha256 `d12de01965319dd6…`).
문장 대장: `docs/nts22/ledger/2005두50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2005Du50

namespace I1

/-!
## 쟁점 2005두50-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s16] 원문: "위 개정규정의 적용이 소급과세 금지원칙이나 신뢰보호의 원칙에 위배됨을 전제로 하는 원고의 이 부분 상고이유에 관한 주장은 이유 없다"

이 판결이 스스로 세운 법리로 증명함: law_at_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고 법인의 1996 사업연도 귀속분 법인세" -/
  f1 : w.tax = some .corp
  /-- [원심 부산고등법원 2004-12-03 선고 2004누305 · a52] 원문: "1996사업연도의 사업종료일자는 1996. 12. 31."
  상급심이 수긍함: [s15] "피고의 부과처분이 소급과세에 해당하지 않는다는 취지로 판단한 것은 정당하고" -/
  f2 : w.periodEnd = some 19961231
  /-- [s14] 원문: "1996. 12. 31. 대통령령 제15192호로 개정되어 같은 날부터 시행된" -/
  f3 : w.amendedOn = some 19961231

theorem holding (w : World) (hf : Findings w) : NotRetroactive w := by
  exact ⟨19961231, 19961231, .periodEnd _ (Or.inl hf.f1) hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corp
    periodEnd := some 19961231
    amendedOn := some 19961231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2005Du50
