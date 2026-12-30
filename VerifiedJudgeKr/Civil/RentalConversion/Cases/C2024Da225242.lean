import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2025-11-06 선고 2024다225242 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2025-11-06_2024다225242.md` (sha256 `99c2fd416d86e69d…`).
문장 대장: `docs/rent21/ledger/2024다225242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2024Da225242

namespace I1

/-!
## 쟁점 2024다225242-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s38] 원문: "원고 1, 원고 2, 원고 3은 공공주택특별법 제50조의3 제1항 제1호 (라)목이 정하는 우선 분양전환 요건을 갖추었으나"

**미증명** (no_facts): 선착순의 방법으로 선정됐는지는 피고가 상고이유로 다툰 점이어서(s47, s48) route = .firstCome을 받으면 순환이다. 계속 거주와 입주 시 주택소유기준 충족을 말하는 구절도 없다(원심 판단의 결론만 수긍).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "국민주택기금의 지원을 받아 순천시 (이하 생략) 일대에 공공건설임대주택인 ○○○ 아파트(이하 ‘이 사건 아파트’라 한다)를 건설하고" -/
  f1 : w.publicBuilt = some true
  /-- [s38] 원문: "공공주택특별법 제50조의3 제1항 제1호" -/
  f2 : w.basis = some (.cited .pub2021)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Governs w .pub2021 ∧ w.publicBuilt = some true := by
  exact ⟨by simp [Governs, basisLaw, hf.f2], hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    basis := some (.cited .pub2021) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다225242-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s38] 원문: "원고 5, 원고 6, 원고 7, 원고 10, 원고 11은 공공주택특별법 제50조의3 제1항 제1호 (다)목이 정하는 우선 분양전환 요건을 갖추지 못하였다고 본 원심판단의 결론은 수긍할 수 있다"

**미증명** (no_facts): 어느 요건을 어떤 사실 때문에 갖추지 못했는지(주택 소유, 거주, 양도 등) 말하는 구절이 없다. 결론만 있으므로 이를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "국민주택기금의 지원을 받아 순천시 (이하 생략) 일대에 공공건설임대주택인 ○○○ 아파트(이하 ‘이 사건 아파트’라 한다)를 건설하고" -/
  f1 : w.publicBuilt = some true
  /-- [s38] 원문: "공공주택특별법 제50조의3 제1항 제1호" -/
  f2 : w.basis = some (.cited .pub2021)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Governs w .pub2021 ∧ w.publicBuilt = some true := by
  exact ⟨by simp [Governs, basisLaw, hf.f2], hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    basis := some (.cited .pub2021) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024다225242-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s39] 원문: "분양전환의 합의가 이루어졌다고 볼 개연성이 크다"

**미증명** (court_undetermined): 피고의 안내가 청약이라고 했지만 합의 성립은 "개연성이 크다"고만 하고 파기환송했다. 계약의 성립은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "국민주택기금의 지원을 받아 순천시 (이하 생략) 일대에 공공건설임대주택인 ○○○ 아파트(이하 ‘이 사건 아파트’라 한다)를 건설하고" -/
  f1 : w.publicBuilt = some true
  /-- [s38] 원문: "공공주택특별법 제50조의3 제1항 제1호" -/
  f2 : w.basis = some (.cited .pub2021)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    basis := some (.cited .pub2021) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.RentalConversion.Cases.C2024Da225242
