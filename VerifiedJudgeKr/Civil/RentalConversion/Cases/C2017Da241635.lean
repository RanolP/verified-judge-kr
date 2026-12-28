import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2019-04-25 선고 2017다241635 (분양전환가격감액청구의소)

원문: precedent-kr `민사/대법원/대법원_2019-04-25_2017다241635.md` (sha256 `906e32f60ed0d167…`).
문장 대장: `docs/rent21/ledger/2017다241635.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da241635

namespace I1

/-!
## 쟁점 2017다241635-1 — 검증용(사후 검증)

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s20] 원문: "피고가 산정하여 분양계약을 체결한 분양전환가격은 위와 같이 법령에 따라 산정한 분양전환가격을 넘지 않는다"

**미증명** (no_facts): 초과 여부가 바로 다툰 점이어서 '넘지 않는다'는 판단을 전제로 받으면 순환이다. 계약가격, 상한가격, 건설원가, 감정평가금액의 금액이 판결문에 없어 계산으로 끌어낼 수 없다. 전용면적과 임대의무기간의 햇수를 바로 말하는 구절도 없다(5년간 임대했다는 구절뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설임대주택으로 5년간 임대하였다" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다241635-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s18] 원문: "주택건설사업계획을 승인받은 무렵 택지의 공급이 있었다고 보아야 하므로"

**미증명** (rule_gap): 택지비 산정 기준(추정 조성원가의 시점, 사업계획승인 무렵의 택지개발업무처리지침 할인율)은 규칙과 어휘에 없다. 규칙은 건축비만 다룬다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공공건설임대아파트인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da241635
