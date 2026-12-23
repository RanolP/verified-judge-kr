import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2023-05-18 선고 2022두31570 (법인세등부과처분취소·경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2022두31570_31587.md` (sha256 `bcd9367402f695f9…`).
문장 대장: `docs/cit52/ledger/2022두31570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2022Du31570

namespace I4

/-!
## 쟁점 2022두31570-4 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s54] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 부당행위계산 부인 규정의 적용요건 및 상표권 사용료의 산정 방법에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 특수관계 요건의 구절이 없다. 판결문은 상표 사용자를 '동부그룹의 계열사들'이라고만 하고, 원고가 같은 기업집단에 속한다거나 그 계열사들이 원고의 특수관계인이라는 사실·판단을 말하는 문장이 없다(원고 상호에서 미루어 짐작하지 않았다). 유형 해당(무상 제공, 시가 7,247,131,508원)과 경제적 합리성 결여는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2016. 2. 12. 대통령령 제26981호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 26981
  /-- [s44] 원문: "동부그룹의 계열사들이 2010년부터 2014년까지 이 사건 상표를 사용한 것" -/
  f3 : w.form = .lending
  /-- [s44] 원문: "그들로부터 상표권 사용료를 지급받지 않았다" -/
  f4 : w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "7,247,131,508원은 객관적이고 합리적인 방법으로 평가한 가액으로서 이 사건 상표권 사용료의 시가에 해당한다" -/
  a1 : Market w 7247131508
  /-- [s52] 원문: "이 사건 상표권 사용료를 지급받지 않은 것은 경제적 합리성을 결여한 비정상적인 거래행위에 해당한다" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  refine ⟨7247131508, ha.a1, by simp [hf.f4], ?_⟩
  unfold GapOk
  refine Or.inr (Or.inr (Or.inr ?_))
  rw [hf.f4]
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 26981
    form := .lending
    price := 0
    comparables := [{ amount := 7247131508 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨.comparable { amount := 7247131508 } ⟨by simp [model, World.base], rfl, trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT52.Cases.C2022Du31570
