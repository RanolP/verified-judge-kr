import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-01-23 선고 2023다313401 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-01-23_2023다313401.md` (sha256 `60571cc26fc48115…`).
문장 대장: `docs/minwage6/ledger/2023다313401.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da313401

namespace I1

/-!
## 쟁점 2023다313401-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s18] 원문: "소정근로시간을 단축하기로 합의한 것은 강행법규인 최저임금법 제6조 제5항 등의 적용을 회피하기 위한 탈법행위로서 무효이므로"

**미증명** (other): 순환: 소정근로시간 단축 합의가 최저임금법 특례조항의 적용을 잠탈·회피하기 위한 탈법행위인지가 바로 다툰 점이다. 규칙이 요구하는 회피 목적(evadePurpose)과 불일치(mismatch)는 그 쟁점의 평가이고, 판결문은 원심의 이유를 옮기지 않아 정액사납금제·실제 근무형태의 변경 여부를 말하는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고와 피고 노동조합이 2015년, 2018년, 2019년 각 임금협정을 통하여 소정근로시간을 단축하기로 합의한 것" -/
  f1 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다313401-2 — 검증용(사후 검증)

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s18] 원문: "원고들에 대하여 2013년 임금협정에서 정한 소정근로시간을 적용하여 최저임금액에 미달하는 임금액수를 산정하여야 한다"

**미증명** (no_facts): 2013년 임금협정이 정한 1일 근로시간의 수치가 판결문에 없어 priorDayMin과 assertedDayMin을 적을 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "회피하기 위한 탈법행위로서 무효이므로" -/
  a1 : ClauseVoid w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sham := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다313401-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s26] 원문: "부가가치세 감면분 선지급금이 최저임금 산정 비교대상 임금에 포함되지 아니한다고 판단하였다"

**미증명** (other): 순환: 부가가치세 경감세액이 "근로자의 생활 보조와 복리후생을 위하여 지급하는 임금"인지가 바로 다툰 점이다(s24). item.nature를 welfareCash로 적으면 법원의 분류를 되풀이한다. Nature에 부가가치세 경감세액 지급분을 사실로 적을 항목이 없고, 그것을 복리후생 임금으로 보는 법리(2012두22003)도 규칙에 없다. 사업장 소재지와 근로 기간의 구절도 없다.
-/

end I3

end VJK.Labor.MinimumWage.Cases.C2023Da313401
