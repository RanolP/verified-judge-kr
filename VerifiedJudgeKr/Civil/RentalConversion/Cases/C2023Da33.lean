import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-12-14 선고 2023다33 (손해배상금등)

원문: precedent-kr `민사/대법원/대법원_2023-12-14_2023다33.md` (sha256 `928e878e04b7e071…`).
문장 대장: `docs/rent21/ledger/2023다33.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2023Da33

namespace I1

/-!
## 쟁점 2023다33-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s33] 원문: "원고 등이 위와 같은 증명을 다하였는지 여부를 살펴보고 이를 바탕으로 그 부당이득반환청구의 당부를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 우선 분양전환 요건의 증명책임이 원고 등에게 있는데 원심이 별다른 증명 없이 선착순 선정과 무주택을 인정했다고 파기환송했다. 자격이 있는지는 결론을 내지 않았다. 원심의 인정은 파기됐으므로 쓰지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 2023다33-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s38] 원문: "위 선정자들은 구 임대주택법 제21조 제1항 제1호에서 정한 우선 분양전환 요건을 모두 갖추었다"

**미증명** (no_facts): 별지 4 선정자들의 자격은 "제1호의 요건을 모두 갖추었다"는 결론으로만 적혀 있다. 계속 거주와 무주택에 관한 사실이 없고, 그 결론을 거주·무주택 사실로 풀어 받으면 순환이다. 결론 문장은 원심의 판단이고 대법원이 s42에서 수긍했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "이 사건 임대아파트는 공공건설임대주택이므로" -/
  f1 : w.publicBuilt = some true
  /-- [s38] 원문: "구 임대주택법 제21조 제1항 제1호에서 정한" -/
  f2 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다33-3 — 검증용(사후 검증)

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s39] 원문: "분양전환가격은 구 임대주택법 등 관련 법령에서 정한 분양전환가격 산정기준에 따라 산정된다"

**미증명** (no_facts): 산정기준이 적용된다는 결론에 필요한 전용면적이 85제곱미터 이하라는 구절이 없고, 계약 가격과 정당한 분양전환가격의 금액이나 초과했다는 판단 구절도 없다. 별지 4 선정자들이 우선 분양전환 대상자라는 점과 산정기준의 적용범위는 상고이유로 다툰 점이라 결론을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "구 임대주택법 제21조 제1항 제1호에서 정한" -/
  f1 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023다33-4 — 검증용(사후 검증)

법원의 결론: 건축비 산정이 기준에 맞는다
[s17] 원문: "원심판단에 상고이유 주장과 같이 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나거나 분양전환가격 산정의 기초가 되는 실제 건축비의 범위, 택지비 산정 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 다툰 점은 퇴직급여·광고선전비·일반관리비·분담금이 실제 건축비에 들어가는지, 미술장식 설치비·설계비·감리비·부가가치세가 빠지는지, 택지비와 선납이자를 어떻게 셈하는지다. 규칙은 건축비 총액의 비교(CostOk)만 담고 항목별 산정을 다루지 않는다. 판결문에 건축비 금액도 없다.
-/

end I4

end VJK.Civil.RentalConversion.Cases.C2023Da33
