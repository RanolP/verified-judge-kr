import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1999-01-29 선고 97누15821 (특별부가세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-01-29_97누15821.md` (sha256 `75c7c8d1201b6b29…`).
문장 대장: `docs/cit52/ledger/97누15821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C97Nu15821

namespace I1

/-!
## 쟁점 97누15821-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "이와 결론을 같이 한 원심의 판단은 결과적으로 정당하고"

**미증명** (no_facts): 판례내용에 원고와 양수인의 특수관계를 말하는 인정사실 구절이 없다(s8의 '특수관계 있는 자와의 거래'는 법령 내용이다). 또 비교 거래가격이나 감정가액이 없다는 구절이 없어 배율방법 평가액이 시가라는 점도 그 둘을 조건으로 해서만 끌어낼 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 제20조(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1994. 12. 31. 대통령령 제14468호로 개정되기 전의 것) 제124조의2" -/
  f2 : w.decreeBefore = some 14468
  /-- [s9] 원문: "이 사건 거래 당시(1989. 2. 10.)" -/
  f3 : w.actDate = 19890210
  /-- [s9] 원문: "이 사건 토지의 양도" -/
  f4 : w.form = .transfer
  /-- [s9] 원문: "그 양도가액은 금 16,733,000원에 불과하여" -/
  f5 : w.price = 16733000
  /-- [s9] 원문: "당시 이 사건 토지의 배율방법에 의하여 평가한 가액은 금 67,893,000원" -/
  f6 : w.supplementary = some 67893000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지와 같이 국세청장이 정하는 특정지역에 속하는 토지는 과세시가표준액에 의하여 평가하는 것이 아니라 배율방법에 의하여 평가하도록 되어 있어" -/
  a1 : w.supplementaryLawful
  /-- [s9] 원문: "이 사건 토지의 양도는 정상적인 거래라고 볼 수 없으므로" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∀ c, ¬ ComparableOk w c) → w.appraisals = [] → TypeMet w ∧ ¬ w.rational := by
  intro hc hap
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f4]
  refine ⟨67893000, .supplementary 67893000 hc (Or.inl hap) hf.f6 ha.a1, by simp [hf.f5], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 14468
    actDate := 19890210
    form := .transfer
    price := 16733000
    supplementary := some 67893000
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C97Nu15821
