import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-05-30 선고 2023다279402 (임금·부당이득금반환[택시회사의 소정근로시간 단축 합의가 무효인지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-05-30_2023다279402_280563.md` (sha256 `948f645a96d27f04…`).
문장 대장: `docs/minwage6/ledger/2023다279402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da279402

namespace I1

/-!
## 쟁점 2023다279402-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "이 사건 소정근로시간 단축 합의는 이 사건 특례조항의 적용을 잠탈하기 위한 탈법행위로 볼 여지가 크다"

**미증명** (court_undetermined): 탈법행위로 볼 여지가 크다고만 하고 필요한 심리를 다하지 않았다며 환송했다(s39, s41). 상당한 불일치가 있었을 것으로 추단된다는 설시(s31)는 이 쟁점에서 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "피고의 택시운전근로자들과 노동조합은" -/
  f1 : w.taxi = some true
  /-- [s27] 원문: "2010. 7. 1. 피고의 소재지인 ○○시에서 시행되자" -/
  f2 : w.region = some .city
  /-- [s37] 원문: "정액사납금제의 유지를 요구하였고, 이러한 근로자 측의 요구사항을 피고가 받아들여" -/
  f3 : w.fixedQuota = some true
  /-- [s27] 원문: "1일 소정근로시간을 기존의 6.6시간에서 약 24% 줄여 5시간으로 정하는 내용의 2011년 임금협정을 체결하였다" -/
  f4 : w.shortened = some true
  /-- [s27] 원문: "1일 소정근로시간을 기존의 6.6시간에서" -/
  f5 : w.priorDayMin = some 396

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    shortened := some true
    priorDayMin := some 396 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2023Da279402
