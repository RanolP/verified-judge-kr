import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2025-02-20 선고 2024두56436 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2025-02-20_2024두56436.md` (sha256 `87042da83f5bc09f…`).
문장 대장: `docs/cit41/ledger/2024두56436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2024Du56436

namespace I2

/-!
## 쟁점 2024두56436-2 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s32] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: contribution_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "현물출자하고 그 대가로 소외 1 회사 발행주식 27,555주" -/
  f1 : w.method = .contributionShare
  /-- [s11] 원문: "2016. 11. 24." -/
  f2 : w.era = some (eraOfDate 20161124)
  /-- [s11] 원문: "2016. 11. 24." -/
  f3 : w.acqDate = some 20161124
  /-- [s15] 원문: "이 사건 계약서에서 정한 이 사건 출자주식의 가액인 약 756억 원" -/
  f4 : w.officeBasis = some .givenBookValue

theorem holding (w : World) (hf : Findings w) : OfficeWrong w := by
  refine ⟨fun h => by simp [hf.f1] at h, .givenBookValue, .marketValue, hf.f4, ?_, by decide⟩ ; simp [basis, eraOfDate, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .contributionShare
    era := some (eraOfDate 20161124)
    acqDate := some 20161124
    officeBasis := some .givenBookValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2024Du56436
