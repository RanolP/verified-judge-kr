import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1987-08-25 선고 86누915 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-08-25_86누915.md` (sha256 `66900843637ae9f3…`).
문장 대장: `docs/vat3/ledger/86누915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu915

namespace I1

/-!
## 쟁점 86누915-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s8] 원문: "원고의 이 사건 건물의 신축 및 1층부분의 양도행위에 대하여 한 피고의 이 사건 과세처분은 위법하다는 취지로 판시하고 있는 바"

**미증명** (rule_gap): 시행규칙 제1조 제1항에 해당하지 않는다는 것만으로는 사업자가 아니라고 할 수 없다(사업형태·계속적 의사의 길이 남는다). 소유 목적으로 신축한 건물을 자금압박으로 일부 처분한 것이 사업이 아니라는 일반 규칙이 없다. 2회 이상 판매 요건의 부정은 판결이 과세기간별로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1981.6.2부터 1982.2.26까지 위 각 임차인들에게 각 그 임차부분을 양도한" -/
  f1 : w.supplier = some .subject
  /-- [s8] 원문: "1층부분을 처분키로 하고" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "부동산의 매매를 사업목적으로 나타내어 부동산을 판매했다고도 볼 수 없으며" -/
  a1 : ¬ w.declaredSaleBusiness

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu915
