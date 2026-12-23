import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2023-05-18 선고 2018두33005 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2018두33005.md` (sha256 `606d76afc1f58080…`).
원심: 서울고등법원 2017-12-13 선고 2016누75946, precedent-kr `세무/하급심/서울고등법원_2017-12-13_2016누75946.md` (sha256 `b338ad651a07d74c…`).
제1심: 서울행정법원 2016-10-28 선고 2015구합78571, precedent-kr `세무/하급심/서울행정법원_2016-10-28_2015구합78571.md` (sha256 `9e11e4f2358d037d…`).
문장 대장: `docs/cit52/ledger/2018두33005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2018Du33005

namespace I1

/-!
## 쟁점 2018두33005-1 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s24] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 부당행위계산 부인에서의 경제적 합리성, 상표권 사용료의 산정 방법 및 감정 결과의 신빙성 판단에 대한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 특수관계(Related)를 끌어낼 사실이 없다. 판결문은 엠비씨아카데미를 '원고의 자회사'라고만 하고 출자비율을 적지 않았고, 특수관계를 판단한 구절도 없다(s22의 '부당행위계산 부인 대상에 해당한다고 보고'는 피고의 평가). 유형 해당(감정가액 시가 대비 무상 제공)과 경제적 합리성 결여만 부분 증명했다. 원심(2016누75946)과 제1심(2015구합78571)의 인정사실도 엠비씨아카데미를 "원고의 자회사"라고만 적고(a41, b49) 출자비율이나 임원 관계를 적지 않았다(지분 100%라는 b117은 다른 회사인 엠비씨프로덕션에 관한 것). 그래서 하급심 문장으로도 특수관계를 끌어낼 수 없어 그대로 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2011. 12. 31. 법률 제11128호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 11128
  /-- [m1] 원문: "구 법인세법 시행령(2012. 2. 2. 대통령령 제23589호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 23589
  /-- [s20] 원문: "상표를 문화사업 및 방송교육사업 등에 사용하였고" -/
  f3 : w.form = .lending
  /-- [s21] 원문: "원고는 엠비씨아카데미로부터 상표권 사용료를 지급받지 않았다" -/
  f4 : w.price = 0
  /-- [s19] 원문: "상표(이하 ‘이 사건 상표’라 한다)를 등록한 상표권자이다" -/
  f5 : w.asset = .other
  /-- [s22] 원문: "위 상표권 사용료에 대한 원심 감정인의 시가 감정가액인 1,583,739,000원" -/
  f6 : w.appraisals = [1583739000]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "이 사건 상표권 사용료에 대한 객관적 교환가치 또는 일반적 거래 가격이 존재하지 않거나 불분명한 경우에 해당하는" -/
  a1 : ∀ c, ¬ ComparableOk w c
  /-- [s23] 원문: "원고가 엠비씨아카데미로부터 상표권 사용료를 지급받지 않은 것은 경제적 합리성을 결여한 비정상적인 거래행위에 해당한다" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  refine ⟨1583739000, .appraisal 1583739000 ha.a1 (by simp [AppraisalAllowed, hf.f5]) hf.f6, by simp [hf.f4], ?_⟩
  refine Or.inr (Or.inr (Or.inr ?_))
  simp [hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11128
    decreeBefore := some 23589
    form := .lending
    price := 0
    asset := .other
    appraisals := [1583739000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_, ?_⟩⟩
  · intro c h
    simp [ComparableOk, model, World.base] at h
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2018Du33005
