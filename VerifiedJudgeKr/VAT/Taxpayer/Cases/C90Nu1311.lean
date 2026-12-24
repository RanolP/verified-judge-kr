import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1990-05-22 선고 90누1311 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-22_90누1311.md` (sha256 `234ac41d3757cdfa…`).
문장 대장: `docs/vat3/ledger/90누1311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu1311

namespace I1

/-!
## 쟁점 90누1311-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원심의 위 사실인정과 판단은 수긍이 가고"

**미증명** (other): 약 5년간 10개 신축·7개 양도라는 사실은 있으나 과세기간별 취득·판매 횟수가 없어 시행규칙 제1조 제1항을 적용할 수 없고, 사업형태 구절도 없다. 계속·반복성 판단은 곧 결론이라 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 중7회에 걸쳐 7개의 부동산을 양도한" -/
  f1 : w.supplier = some .subject
  /-- [s9] 원문: "10개의 부동산을 연이어 신축 취득하여" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "수익을 목적으로 한 사업활동으로 볼 수 있을 정도의 계속성과 반복성이 있었다고 보는 것이 상당하고" -/
  a1 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누1311-2 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s13] 원문: "위 소외 1의 지분부분에 대한 부가가치세까지 포함하여 원고에게 부과한 위 부가가치세부과처분은 위 소외 1의 지분부분에 한하여 위법하다"

**미증명** (other): ¬Liable은 "공유자가 사업자가 아니다"라는 s13의 판단 하나로 곧바로 나온다(국세기본법 제25조 연대납세의무의 부정). 그 판단이 다툼의 답이라 순환으로 보았다. "단 1회 처분"에서 사업자 부정을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 소외 1은 단 1회 위 7번 건물의 1/2지분을 처분" -/
  f1 : w.supplier = some .coOwner
  /-- [s13] 원문: "위 7번 건물의 1/2지분을 처분" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 소외 1을 부가가치세법시행규칙 제1조 제1항 소정의 부동산매매업자라고 볼 수는 없다" -/
  a1 : ¬ w.coOwnerIsBusiness

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .coOwner
    realEstate := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Taxpayer.Cases.C90Nu1311
