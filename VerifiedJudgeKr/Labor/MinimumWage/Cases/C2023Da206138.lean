import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-10-25 선고 2023다206138 (임금[최저임금법 특례조항 시행 이후 신설된 택시회사의 소정근로시간 합의의 효력이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-10-25_2023다206138.md` (sha256 `827961c879335fa0…`).
문장 대장: `docs/minwage6/ledger/2023다206138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da206138

namespace I1

/-!
## 쟁점 2023다206138-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "이 사건 취업규칙 및 이 사건 각 임금협정에서 정한 소정근로시간은 모두 무효로 볼 여지가 크다"

**미증명** (court_undetermined): 무효라고 볼 여지(소지)가 크다고만 하고(s29) 필요한 심리를 다하지 않았다며 환송했다(s30). 합의의 효력을 확정하지 않았다. 회피 목적·불일치에 관한 설시는 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고와 같은 △△시 소재 택시회사에 소속된 택시운전근로자의 운행실태" -/
  f1 : w.taxi = some true
  /-- [s23] 원문: "피고의 소재지인 △△시" -/
  f2 : w.region = some .city
  /-- [s47] 원문: "정액사납금제하에서 1일 2교대제 또는 1인 1차제 형태로" -/
  f3 : w.fixedQuota = some true
  /-- [s24] 원문: "소정근로시간을 최초로 정하였다고 볼 수 있다" -/
  f4 : w.firstSetAfter = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    firstSetAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다206138-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s48] 원문: "원고들과 피고의 의사를 보충하여 근로계약을 해석하는 방법으로 소정근로시간을 확정할 여지가 충분한데도"

**미증명** (court_undetermined): 합의의 무효가 "볼 여지가 크다"(s29)에 그쳐 ClauseVoid를 전제로 받을 수 없고, 필요한 심리를 다하지 않았다며 환송했다(s48). 법리(SupplementNeeded)는 규칙에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고와 같은 △△시 소재 택시회사에 소속된 택시운전근로자의 운행실태" -/
  f1 : w.taxi = some true
  /-- [s23] 원문: "피고의 소재지인 △△시" -/
  f2 : w.region = some .city
  /-- [s47] 원문: "정액사납금제하에서 1일 2교대제 또는 1인 1차제 형태로" -/
  f3 : w.fixedQuota = some true
  /-- [s24] 원문: "소정근로시간을 최초로 정하였다고 볼 수 있다" -/
  f4 : w.firstSetAfter = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    firstSetAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2023Da206138
