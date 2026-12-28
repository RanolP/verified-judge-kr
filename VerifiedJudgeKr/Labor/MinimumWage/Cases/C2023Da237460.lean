import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-01-04 선고 2023다237460 (임금)

원문: precedent-kr `민사/대법원/대법원_2024-01-04_2023다237460.md` (sha256 `888b84c0d62a5c3f…`).
원심: 대구고등법원 2023-05-03 선고 2021나25985, precedent-kr `민사/하급심/대구고등법원_2023-05-03_2021나25985.md` (sha256 `bc8cb3bfc42947f1…`).
문장 대장: `docs/minwage6/ledger/2023다237460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da237460

namespace I1

/-!
## 쟁점 2023다237460-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 유효하다
[s18] 원문: "강행법규인 최저임금법상 특례조항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효라고 보기 어렵다"

**미증명** (other): 순환: 탈법행위로서 무효인지가 이 쟁점에서 다툰 점이다. 결론 ¬ ClauseVoid w를 증명하려면 회피 목적이 없었다거나 정함이 형식에 불과하지 않다는 평가(¬ w.evadePurpose, ¬ w.sham, ¬ w.mismatch)를 받아야 하는데, 그것이 곧 다툰 판단이다. 판결이 든 근거(감축 폭이 40분에 불과함, 직전 시간으로 환산해도 최저임금보다 현저히 높음)를 회피 목적의 부정으로 잇는 규칙도 없다. 환산 결과는 쟁점 3에서 따로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a20] 원문: "이른바 ‘정액사납금제’ 형태로 임금을 지급받아 왔다"
  상급심에서 파기·배척되지 않음: 다툼 없는 사실로 인정한 임금 체계이고(a40), 대법원은 주휴시간을 넣은 계산과 탈법행위 판단만 파기했다. -/
  f1 : w.fixedQuota = some true
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a23] 원문: "2009. 7. 1.부터 피고가 소재한 대구 지역에 시행되었다"
  상급심에서 파기·배척되지 않음: 소재지는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f2 : w.region = some .metro
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a18] 원문: "원고들은 피고와 근로계약을 체결하고 피고의 택시를 운전하는 근로자이거나 근로자였다가 퇴사한 사람들이다"
  상급심에서 파기·배척되지 않음: 당사자 지위는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f3 : w.taxi = some true
  /-- [s18] 원문: "2013년 단체협약은 2011년 단체협약에 비해 일 근로시간을 40분 감축한 것" -/
  f4 : w.shortened = some true
  /-- [s13] 원문: "2011년 단체협약에서 정한 1일 6시간 40분" -/
  f5 : w.priorDayMin = some 400

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .metro
    taxi := some true
    shortened := some true
    priorDayMin := some 400 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다237460-2 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 유효하다
[s19] 원문: "역시 강행법규인 최저임금법상 특례조항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효라고 보기 어렵다"

**미증명** (other): 순환: 탈법행위로서 무효인지가 이 쟁점에서 다툰 점이다. 결론 ¬ ClauseVoid w를 증명하려면 회피 목적이 없었다거나 정함이 형식에 불과하지 않다는 평가(¬ w.evadePurpose, ¬ w.sham, ¬ w.mismatch)를 받아야 하는데, 그것이 곧 다툰 판단이다. 단축이 없었다는 사실(f4)은 ClauseVoid의 갈래 가운데 단축 갈래만 막고, 형식에 불과한지(w.sham)와 상당한 불일치(w.mismatch) 갈래는 남는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a20] 원문: "이른바 ‘정액사납금제’ 형태로 임금을 지급받아 왔다"
  상급심에서 파기·배척되지 않음: 다툼 없는 사실로 인정한 임금 체계이고(a40), 대법원은 주휴시간을 넣은 계산과 탈법행위 판단만 파기했다. -/
  f1 : w.fixedQuota = some true
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a23] 원문: "2009. 7. 1.부터 피고가 소재한 대구 지역에 시행되었다"
  상급심에서 파기·배척되지 않음: 소재지는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f2 : w.region = some .metro
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a18] 원문: "원고들은 피고와 근로계약을 체결하고 피고의 택시를 운전하는 근로자이거나 근로자였다가 퇴사한 사람들이다"
  상급심에서 파기·배척되지 않음: 당사자 지위는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f3 : w.taxi = some true
  /-- [s19] 원문: "2015년 단체협약은 소정근로시간을 전혀 단축하지 않은 상태에서 1일 사납금만 다소 증액한 것" -/
  f4 : w.shortened = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .metro
    taxi := some true
    shortened := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다237460-3 — 검증용(사후 검증)

법원의 결론: 최저임금액에 미달하지 않는다
[s18] 원문: "합계액 949,110원을 직전 단체협약에 따른 월 소정근로시간(주휴시간 제외)으로 나눈 임금액이 2013년부터 2015년까지의 법정 시간당 최저임금보다도 현저히 높은 점"

**미증명** (vocab_gap): 법원이 견준 것은 청구 기간의 임금이 아니라, 단축 합의가 회피 목적이었는지를 보려고 종전 월 소정근로시간으로 나누어 본 가정적 시간급이다. World의 근로 기간을 2015년으로 적으면 구절보다 넓은 말이 되어 MeetsMin을 목표로 할 수 없다. 환산한 값이 2015년 최저임금액 이상이라는 계산만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "‘운전기사 임금 기준표’에 기재된 합계액 949,110원을 직전 단체협약에 따른 월 소정근로시간(주휴시간 제외)으로 나눈 임금액" -/
  f1 : w.wage = some (.parts [⟨.month, 949110, 10000, 2000⟩])

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ g, w.wage = some g ∧ ∀ r, minRate 20150101 = some r → r * (hourly .old g).den ≤ (hourly .old g).num := by
  refine ⟨_, hf.f1, fun r h => ?_⟩
  cases h
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wage := some (.parts [⟨.month, 949110, 10000, 2000⟩]) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023다237460-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "최저임금에 미달하는지 여부나 최저임금에 미달한 임금액을 산정하여야 한다"

**미증명** (court_undetermined): 대법원은 2017년 및 그 이후 단체협약에 관하여 전후 사정과 주휴시간을 뺀 환산 결과를 종합해 탈법행위인지 면밀히 살펴야 한다고만 하고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a20] 원문: "이른바 ‘정액사납금제’ 형태로 임금을 지급받아 왔다"
  상급심에서 파기·배척되지 않음: 다툼 없는 사실로 인정한 임금 체계이고(a40), 대법원은 주휴시간을 넣은 계산과 탈법행위 판단만 파기했다. -/
  f1 : w.fixedQuota = some true
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a23] 원문: "2009. 7. 1.부터 피고가 소재한 대구 지역에 시행되었다"
  상급심에서 파기·배척되지 않음: 소재지는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f2 : w.region = some .metro
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a18] 원문: "원고들은 피고와 근로계약을 체결하고 피고의 택시를 운전하는 근로자이거나 근로자였다가 퇴사한 사람들이다"
  상급심에서 파기·배척되지 않음: 당사자 지위는 다툼 없는 사실이고 대법원이 문제 삼지 않았다. -/
  f3 : w.taxi = some true
  /-- [원심 대구고등법원 2023-05-03 선고 2021나25985 · a51] 원문: "이후 2015년, 2017년, 2018년, 2019년 각 단체협약 및 임금협정을 통하여 순차적으로 소정근로시간이 단축되어"
  상급심에서 파기·배척되지 않음: 각 단체협약이 정한 시간(a34)은 다툼 없는 사실이다. 대법원은 2015년에는 단축이 없었다고 바로잡았지만(s19) 2017년 뒤의 단축 자체는 문제 삼지 않았다. -/
  f4 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fixedQuota := some true
    region := some .metro
    taxi := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2023Da237460
