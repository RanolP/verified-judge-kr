import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1995-01-20 선고 94누7997 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-01-20_94누7997.md` (sha256 `5a93901c6e447592…`).
문장 대장: `docs/nts39/ledger/94누7997.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C94Nu7997

namespace I1

/-!
## 쟁점 94누7997-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "기록에 의하여 살펴 보면 원심의 위와 같은 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문에는 원고들의 지분율과 원고들 사이(또는 다른 주주와)의 특수관계를 말하는 구절이 없다('그 판시와 같은 증거취사를 하여 … 인정'뿐이다). 그래서 과반수 주식 소유집단의 일원이라는 것(Majority w)을 끌어낼 수 없다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [s9] 원문: "원고들은 이 사건 납세의무성립일 현재 소외 범아관광주식회사(이하 소외 회사라고 한다)의 주주로서" -/
  f2 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들은 이 사건 납세의무성립일 현재 소외 범아관광주식회사(이하 소외 회사라고 한다)의 주주로서" -/
  a1 : ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .owned

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f2, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    role := .shareholder
    holders := [{ rel := .self, bp := 0 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누7997-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s14] 원문: "원고들은 위 주식회사 봉명을 통하여 적어도 간접적으로는 위 소외 회사의 운영을 실질적으로 지배할 수 있는 위치에 있었다고 봄이 상당할 것이므로"

**미증명** (no_facts): 이 쟁점에서 법원은 경영권을 넘겨주고 경영에 관여하지 않았더라도, 또 대표이사가 아니었더라도 실질적인 주주이면 과점주주라고 했다. 이 법리는 규칙(1993년 전 제2호는 경영 관여를 묻지 않는다)과 맞지만, 원고들의 지분율과 특수관계를 말하는 구절이 판결문에 없어 Majority w를 끌어낼 수 없다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [s14] 원문: "원심이 확정한 바와 같이 원고들이 이 사건 납세의무성립일 현재 위 소외 회사의 실질적인 주주라면" -/
  f2 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원심이 확정한 바와 같이 원고들이 이 사건 납세의무성립일 현재 위 소외 회사의 실질적인 주주라면" -/
  a1 : ∃ h, h ∈ w.holders ∧ h.rel = .self ∧ h.status = .owned

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f2, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    role := .shareholder
    holders := [{ rel := .self, bp := 0 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C94Nu7997
