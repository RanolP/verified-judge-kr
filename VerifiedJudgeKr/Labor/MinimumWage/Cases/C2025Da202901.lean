import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2026-05-14 선고 2025다202901 (임금[택시회사의 소정근로시간 합의가 무효인지 여부가 문제 된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-05-14_2025다202901.md` (sha256 `cae317cb8909cf35…`).
문장 대장: `docs/minwage6/ledger/2025다202901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2025Da202901

namespace I1

/-!
## 쟁점 2025다202901-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s79] 원문: "이 사건 각 소정근로시간 합의는 무효라고 볼 소지가 크다"

**미증명** (court_undetermined): 무효라고 볼 여지(소지)가 크다고만 하고(s79) 필요한 심리를 다하지 않았다며 환송했다(s81). 합의의 효력을 확정하지 않았다. 회피 목적·불일치에 관한 설시는 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각각 택시운전근로자로 근무하다가 퇴직하였다" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "2009. 7. 1.부터 피고들이 소재한 울산광역시 지역에 시행되어" -/
  f2 : w.region = some .metro
  /-- [s10] 원문: "이른바 정액사납금제 형태로 임금을 지급받았고" -/
  f3 : w.fixedQuota = some true
  /-- [s13] 원문: "피고 ☆☆교통을 제외한 나머지 피고들이 소정근로시간을 단축한 합의" -/
  f4 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    fixedQuota := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다202901-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s72] 원문: "소정근로시간을 종전과 같이 2시간으로 유지한 것은 그 자체로 소정근로시간의 정함이 형식에 불과하거나, 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효라고 볼 소지가 크다"

**미증명** (court_undetermined): 무효라고 볼 여지(소지)가 크다고만 하고(s72·s79) 필요한 심리를 다하지 않았다며 환송했다(s81). 합의의 효력을 확정하지 않았다. 회피 목적·불일치에 관한 설시는 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각각 택시운전근로자로 근무하다가 퇴직하였다" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "2009. 7. 1.부터 피고들이 소재한 울산광역시 지역에 시행되어" -/
  f2 : w.region = some .metro
  /-- [s10] 원문: "이른바 정액사납금제 형태로 임금을 지급받았고" -/
  f3 : w.fixedQuota = some true
  /-- [s61] 원문: "1일 소정근로시간 2시간을 그대로 유지하였고 단축하지는 않았다" -/
  f4 : w.shortened = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    fixedQuota := some true
    shortened := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2025다202901-3 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s76] 원문: "2006년 임금협정상의 소정근로시간에 관한 정함 역시 효력이 없고"

**미증명** (other): 순환: 규칙에서는 형식에 불과하다는 판단(w.sham) 하나로 무효가 되는데, 그 판단이 바로 이 쟁점의 결론이다(s75).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s75] 원문: "피고 ☆☆교통 소속의 택시운전근로자들의 2006년 임금협정 당시의" -/
  f1 : w.taxi = some true
  /-- [s12] 원문: "2009. 7. 1.부터 피고들이 소재한 울산광역시 지역에 시행되어" -/
  f2 : w.region = some .metro

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2025다202901-4 — 검증용(사후 검증)

법원의 결론: 유효한 종전 정함이 없어 법원이 당사자의 의사를 보충해 소정근로시간을 확정해야 한다
[s76] 원문: "근로관계 당사자들의 의사를 보충하는 방법으로 1인 1차제의 유효한 소정근로시간을 확정하였어야 한다"

**미증명** (other): 순환을 피하려고 미증명으로 둔다. SupplementNeeded에는 2009년 이후 합의의 무효(ClauseVoid)가 필요한데 이 법원은 그 합의가 무효라고 "볼 소지가 크다"(s79)고만 하고 환송했다. 유효한 종전 정함이 없다는 것(s76)만 판단 전제로 옮겼다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s76] 원문: "종전의 2006년 임금협정상의 소정근로시간에 관한 정함 역시 효력이 없고, 그 밖에 달리 단체협약, 취업규칙 등에서 유효한 소정근로시간의 정함이 없으므로" -/
  a1 : w.noPrior = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noPrior := some true }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2025Da202901
