import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1992-07-24 선고 92누5225 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-24_92누5225.md` (sha256 `ba37490c7c88a9e5…`).
문장 대장: `docs/vat3/ledger/92누5225.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C92Nu5225

namespace I1

/-!
## 쟁점 92누5225-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s13] 원문: "원고들은 부가가치세법의 과세대상이 되는 부동산매매업자라고 볼 수 없는 것임에도"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 단 1회 양도 사실만으로 계속적 의사를 부정하는 규칙은 없다. 시행규칙 제1조 제1항에 해당하지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 건물전체를 소외 1 1인에게 양도처분하기에 이른" -/
  f1 : w.supplier = some .subject
  /-- [s10] 원문: "위 건물전체를 소외 1 1인에게 양도처분" -/
  f2 : w.realEstate = true
  /-- [s10] 원문: "원고들이 이 사건 건물을 단 1회 양도처분하였을 뿐" -/
  f3 : w.salesInPeriod = some 1

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "일정한 정도의 사업형태를 갖추고 계속적이고 반복적인 의사로서 부동산매매업을 영위하였다고는 도저히 보기 어렵" -/
  a1 : ¬ (w.bizForm ∧ w.continuingIntent)
  /-- [s12] 원문: "부동산의 매매를 사업목적으로 나타내어 이 사건 건물을 판매했다고도 볼 수 없을" -/
  a2 : ¬ w.declaredSaleBusiness

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DeemedRealEstateDealer w := by
  intro ⟨_, h⟩
  rcases h with h | ⟨_, _, s, hs, h2⟩
  · exact ha.a2 h
  · rw [hf.f3] at hs
    cases hs
    omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true
    salesInPeriod := some 1 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C92Nu5225
