import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-07-25 선고 2021다229076 (임금·부당이득금)

원문: precedent-kr `민사/대법원/대법원_2024-07-25_2021다229076_229083.md` (sha256 `fbcd332ab2098ecb…`).
문장 대장: `docs/minwage6/ledger/2021다229076.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2021Da229076

namespace I1

/-!
## 쟁점 2021다229076-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s10] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 소정근로시간 단축 합의의 효력"

**미증명** (other): 순환: 이 쟁점에서 다툰 것이 바로 합의가 탈법행위로 무효인지이고, 회피 목적·실제 근로시간과의 불일치·실제 변경 없음은 그 결론을 이루는 평가다. 판결문에는 그 판단 말고 따로 끌어낼 인정사실이 없어 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "택시운전근로자로 근무한 사람들이거나 그 상속인인 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s9] 원문: "이 사건 소정근로시간 단축 합의" -/
  f2 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다229076-2 — 검증용(사후 검증)

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s9] 원문: "종전 단체협약인 2009년 1차 임금협정의 소정근로시간 조항을 기준으로 최저임금 미달액을 산정하여야 한다고 판단"

**미증명** (no_facts): 2009년 1차 임금협정이 정한 소정근로시간의 수가 판결문에 없다. priorDayMin·assertedDayMin을 적을 수 없다. 원심 판결문은 자료에서 찾지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "택시운전근로자로 근무한 사람들이거나 그 상속인인 사람들이다" -/
  f1 : w.taxi = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "강행법규인 최저임금법 제6조 제5항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효이고" -/
  a1 : ClauseVoid w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다229076-3 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s10] 원문: "신의칙, 사납금 증액에 관한 가정적 효과의사 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 규칙에 신의칙에 관한 술어와 목표가 없다. 신의칙에 반하지 않는다는 평가는 이 쟁점의 결론이기도 해서 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "택시운전근로자로 근무한 사람들이거나 그 상속인인 사람들이다" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021다229076-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "원고들의 인정일이 구체적으로 어떤 사유로 인해 인정된 것이며 성질상 휴일이나 휴가 또는 정당한 이유 있는 결근 중 어느 것에 해당하는지를 심리한 다음"

**미증명** (court_undetermined): 인정일의 사유가 가려지지 않아 지급 대상 시간인지 결론을 내지 않고 환송했다(s25, s26). 사유가 섞여 있어(s21) hourKind를 하나로 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "택시운전근로자로 근무한 사람들이거나 그 상속인인 사람들이다" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2021Da229076
