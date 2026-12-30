import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2022-05-13 선고 2018다224668 (임금·임금·약정금)

원문: precedent-kr `민사/대법원/대법원_2022-05-13_2018다224668_224675_224682.md` (sha256 `6c59fe1890799c73…`).
문장 대장: `docs/minwage6/ledger/2018다224668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2018Da224668

namespace I1

/-!
## 쟁점 2018다224668-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s29] 원문: "강행법규인 이 사건 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효라고 볼 여지가 크다"

**미증명** (other): 순환: 단축이 최저임금 미달을 회피할 의도의 탈법행위인지가 이 쟁점에서 다툰 점이다. 회피 목적(w.evadePurpose)은 s29의 결론 문장 안에 있어 전제로 받지 않는다. s27은 피고가 준비서면에서 한 주장을 적은 것이라 회피 목적의 인정으로 옮기지 않았다. 실제 근무형태는 s26이 ‘변경되었다는 자료가 없다’고만 해서 w.noRealChange도 적지 않았다. 대법원의 표현은 ‘무효라고 볼 여지가 크다’이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고와 근로계약을 체결하고 택시운전 근로자로 근무하다가 퇴사한 사람들" -/
  f1 : w.taxi = some true
  /-- [s11] 원문: "대전광역시에서 일반택시운송사업을 영위하는 회사" -/
  f2 : w.region = some .metro
  /-- [s22] 원문: "운송수입금 중 일정액만 사납금 명목으로 피고에 납부하고 이를 제외한 나머지 운송수입금을 자신이 차지하며" -/
  f3 : w.fixedQuota = some true
  /-- [s23] 원문: "소정근로시간을 ‘1일 6시간 40분’으로 합의하였다" -/
  f4 : w.priorDayMin = some 400
  /-- [s25] 원문: "소정근로시간을 ‘1일 6시간’으로 합의하였으며, 2013. 12. 13. 취업규칙을 개정해 2013. 12. 16.부터 소정근로시간을 ‘1일 2교대 시 1일 4시간 20분’으로 변경하였다" -/
  f5 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    fixedQuota := some true
    priorDayMin := some 400
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다224668-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s34] 원문: "상여금과 만근수당이 이 사건 특례조항과 구 최저임금법 시행령(2018. 12. 31. 대통령령 제29469호로 개정되기 전의 것) 제5조의2에 따라 일반택시운송사업 운전 근로자의 최저임금에 산입되는 임금(이하 ‘비교대상 임금’이라 한다)에 포함되지만"

**미증명** (no_facts): 상여금·만근수당의 지급 조건·지급률이 정해져 있는지, 매월 1회 이상 지급되는지를 말하는 구절이 없고, 근로 기간의 첫날도 없다. 원심 판결문은 자료에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고와 근로계약을 체결하고 택시운전 근로자로 근무하다가 퇴사한 사람들" -/
  f1 : w.taxi = some true
  /-- [s11] 원문: "대전광역시에서 일반택시운송사업을 영위하는 회사" -/
  f2 : w.region = some .metro
  /-- [s34] 원문: "구 최저임금법 시행령(2018. 12. 31. 대통령령 제29469호로 개정되기 전의 것) 제5조의2에 따라" -/
  f3 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018다224668-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s34] 원문: "생산수당은 거기에 포함되지 않는다고 판단하였다"

**미증명** (no_facts): 생산수당을 어떤 조건으로 주는지 말하는 구절이 없다. 이름만 보고 생산고에 따른 임금(nature output)으로 적으면 다툰 분류를 전제로 넣는 것이 된다. 근로 기간의 첫날도 없다. 원심 판결문은 자료에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고와 근로계약을 체결하고 택시운전 근로자로 근무하다가 퇴사한 사람들" -/
  f1 : w.taxi = some true
  /-- [s11] 원문: "대전광역시에서 일반택시운송사업을 영위하는 회사" -/
  f2 : w.region = some .metro
  /-- [s34] 원문: "구 최저임금법 시행령(2018. 12. 31. 대통령령 제29469호로 개정되기 전의 것) 제5조의2에 따라" -/
  f3 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2018다224668-4 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s54] 원문: "원심은 피고의 신의칙 항변을 받아들이지 않았다"

**미증명** (rule_gap): 규칙에 신의칙 항변의 법리와 목표가 없다. 판결문도 ‘받아들이지 않았다’는 결론만 적고 근거 사실을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고와 근로계약을 체결하고 택시운전 근로자로 근무하다가 퇴사한 사람들" -/
  f1 : w.taxi = some true
  /-- [s11] 원문: "대전광역시에서 일반택시운송사업을 영위하는 회사" -/
  f2 : w.region = some .metro

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2018Da224668
