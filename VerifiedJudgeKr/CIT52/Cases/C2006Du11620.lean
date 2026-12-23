import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2008-12-11 선고 2006두11620 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2006두11620.md` (sha256 `8a97153394a939d8…`).
문장 대장: `docs/cit52/ledger/2006두11620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du11620

namespace I1

/-!
## 쟁점 2006두11620-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 무상양도의 판단기준이나 부당행위계산 부인 및 임대차계약에 관한 법리오해, 채증법칙위배 및 심리미진의 위법이 없다"

**미증명** (no_facts): 판결문에 인테리어 시설물의 시가(설치비용 등 금액)를 말하는 구절이 없어 Below w를 끌어낼 수 없고, 무상양도가 경제적 합리성을 결여했다고 말하는 구절도 없다(s12의 '별다른 이유 없이'는 무상양도로 보는 사정의 하나로 든 것이어서 합리성 판단으로 옮기지 않았다). 특수관계도 내용 없이 '특수관계에 있는'이라는 판단 구절만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m4] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제88조" -/
  f2 : w.decreeBefore = some 17826
  /-- [s14] 원문: "이 사건 인테리어 시설물을 설치와 동시에 무상으로 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s12] 원문: "아무런 대가도 받지 아니한 채" -/
  f4 : w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 1 주식회사와 특수관계에 있는 임차원고들" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 17826
    form := .transfer
    price := 0
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두11620-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s27] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 간주임대료 계산에 관한 법리오해의 위법이 없다"

**미증명** (no_facts): 판결문에 실제 임료와 감정가액(적정 임료)의 수치가 없고, 실제 임료가 적정 임료보다 낮다고 법원이 말한 구절도 없다(s15의 '저가 임료'는 원고들 주장을 소개한 부분이다). 경제적 합리성 결여를 말하는 구절도 없다. 감정가액을 시가로 삼을 수 있다는 데까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제88조" -/
  f1 : w.decreeBefore = some 17826
  /-- [s13] 원문: "임차원고들이 최초의 임대차계약 체결 이래 7~11년 동안 계약을 연장·지속시켜 옴" -/
  f2 : w.form = .lending
  /-- [s20] 원문: "이 사건 점포들의 시가(적정 임료)" -/
  f3 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 1 주식회사와 특수관계에 있는 임차원고들" -/
  a1 : Related w
  /-- [s53] 원문: "기업은행에 대한 신관 1층의 임대 사례가 제3자와 사이에 일반적으로 거래된 시가(적정 임료)라고 단정할 수 없어 이 사건 점포들의 시가는 불분명한 경우에 해당하므로" -/
  a2 : ∀ c, ¬ ComparableOk w c

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∀ c, ¬ ComparableOk w c) ∧ AppraisalAllowed w := by
  refine ⟨ha.a2, ?_⟩
  simp [AppraisalAllowed, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17826
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_⟩⟩
  intro c h
  simp [ComparableOk, model, World.base] at h

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du11620
