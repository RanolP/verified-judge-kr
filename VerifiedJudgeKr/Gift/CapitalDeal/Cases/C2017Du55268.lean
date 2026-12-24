import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2017두55268 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두55268.md` (sha256 `fb3f5c01cd70f6b2…`).
문장 대장: `docs/gift38/ledger/2017두55268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du55268

namespace I1

/-!
## 쟁점 2017두55268-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s16] 원문: "제40조 제1항 제2호 (나)목을 근거로 과세할 수 없다는 원심의 결론은 정당"

**미증명** (rule_gap): 인수인 해당 여부(구 증권거래법·자본시장법의 정의)가 쟁점인데 그 정의를 규칙에 담지 않았다. ‘인수인이 아니다’를 판단 전제로 받으면 법원의 결론을 반복하는 것이다. 발행법인으로부터 직접 취득하지 않은 사실만 사실인정에 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목을 증여세 과세의 근거" -/
  f1 : w.basis = some .convertible
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목을 증여세 과세의 근거" -/
  f2 : w.cbItemNa = true
  /-- [s10] 원문: "사채에서 분리된 이 사건 신주인수권을 원고에게 곧바로 매도" -/
  f3 : w.acquiredFromIssuer = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두55268-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s38] 원문: "원심의 이러한 판단은 정당"

**미증명** (no_facts): 제42조 제3항의 적용 제외는 특수관계가 없는 자 사이의 거래에만 미친다. 원심 설시(s33)에 ‘특수관계가 없는 신안상호저축은행과 사이에’라는 말이 있으나 행사가격 결정을 설명하는 문장이고 누구와의 특수관계가 없는지 주어가 없어, 원고와 신주인수권 양도인 사이에 특수관계가 없다는 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "구 상증세법 제42조 제1항 제3호에 기해서도 과세할 수 없다" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "거래의 관행상 정당한 사유가 없다고도 볼 수 없으므로" -/
  a1 : w.justCause

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    justCause := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2017Du55268
