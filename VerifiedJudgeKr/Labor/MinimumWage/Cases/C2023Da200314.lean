import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-12-26 선고 2023다200314 (임금[소정근로시간을 탈법적으로 정하기 전의 소정근로시간 확정이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-12-26_2023다200314.md` (sha256 `df2be22474429efa…`).
문장 대장: `docs/minwage6/ledger/2023다200314.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da200314

namespace I1

/-!
## 쟁점 2023다200314-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s17] 원문: "원심이 2010년 및 그 후의 피고의 소정근로시간 정함을 무효로 본 것은 정당하다"

**미증명** (other): 순환: 소정근로시간 단축 합의가 최저임금법 특례조항의 적용을 잠탈·회피하기 위한 탈법행위인지가 바로 다툰 점이다. 규칙이 요구하는 회피 목적(evadePurpose)과 불일치(mismatch)는 그 쟁점의 평가이고, 실제 근로시간과 "현격한 차이가 있었을 것"(s27)이라는 부분도 그 평가의 일부다. 옮길 수 있는 사실만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고의 택시운전근로자들이 이 사건 특례조항이 시행되기 훨씬 전부터 유지하여 온 근무형태(격일제)" -/
  f1 : w.taxi = some true
  /-- [s19] 원문: "피고의 소재지인 △△시에서 시행되기 하루 전인 2010. 6. 30." -/
  f2 : w.region = some .city
  /-- [s27] 원문: "임금 지급방식(정액사납금제)" -/
  f3 : w.fixedQuota = some true
  /-- [s27] 원문: "2010년 임금협정은 기존의 소정근로시간을 ‘단축’하는 것이었다고 충분히 추단할 수 있다" -/
  f4 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다200314-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "원고들에게 유효한 소정근로시간을 확정한 다음, 이를 바탕으로 최저임금 미달액 등을 산정하였어야 한다"

**미증명** (court_undetermined): 법원은 종전 시간을 석명·심리하고 인정되지 않으면 의사를 보충해 확정하라고 환송했고 시간의 값을 정하지 않았다. 격일제 12시간은 원고들의 주장일 뿐이어서(s29) priorDayMin으로 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고의 택시운전근로자들이 이 사건 특례조항이 시행되기 훨씬 전부터 유지하여 온 근무형태(격일제)" -/
  f1 : w.taxi = some true
  /-- [s19] 원문: "피고의 소재지인 △△시에서 시행되기 하루 전인 2010. 6. 30." -/
  f2 : w.region = some .city
  /-- [s27] 원문: "임금 지급방식(정액사납금제)" -/
  f3 : w.fixedQuota = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원심이 2010년 및 그 후의 피고의 소정근로시간 정함을 무효로 본 것은 정당하다" -/
  a1 : ClauseVoid w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    fixedQuota := some true
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2023Da200314
