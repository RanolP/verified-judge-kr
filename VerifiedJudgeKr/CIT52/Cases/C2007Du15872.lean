import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-12-10 선고 2007두15872 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-10_2007두15872.md` (sha256 `ae27b83a4a6afa4a…`).
원심: 서울고등법원 2007-07-11 선고 2006누30944, precedent-kr `세무/하급심/서울고등법원_2007-07-11_2006누30944.md` (sha256 `ca43e3e8cfe35536…`).
제1심: 서울행정법원 2006-11-08 선고 2006구합20204, precedent-kr `세무/하급심/서울행정법원_2006-11-08_2006구합20204.md` (sha256 `cd5bb1782185b786…`).
문장 대장: `docs/cit52/ledger/2007두15872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du15872

namespace I1

/-!
## 쟁점 2007두15872-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "소외 회사와 위 자회사들 사이의 특수관계가 소멸하는 것은 아니라고 본 원심의 판단은 정당하고"

**미증명** (no_facts): 이 쟁점에서 법원은 특수관계가 소멸하지 않는다는 것만 판단했다(판단 전제 a1로 받음). 자회사에 대한 출자비율을 적은 구절이 없어 특수관계를 사실에서 끌어내지 못한다. 대여 이자율, 당좌대월이자율 등 시가 이자율의 근거, 경제적 합리성 결여를 말하는 구절도 없어 유형 해당과 부당성을 증명할 수 없다. 원심(2006누30944)은 제1심 이유를 그대로 인용했고, 제1심(2006구합20204)도 상대방을 "자회사"라고만 적어(b9) 출자비율이 없으며, "법인세법상 특수관계자인 자회사들"(b42)은 평가다. 약정 이자율·당좌대월이자율·차입금 이자율, 대여일, 경제적 합리성을 말하는 인정사실도 하급심에 없어 그대로 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s22] 원문: "소외 회사가 자회사들에 대하여 보유하고 있는 이 사건 대여금채권 등" -/
  f2 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 회사와 위 자회사들 사이의 특수관계가 소멸하는 것은 아니라고 본 원심의 판단은 정당하고" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, ?_, trivial⟩⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2007두15872-3 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s18] 원문: "대여금채권 등에 관한 인정이자 상당액은 소외 회사의 각 해당 사업연도 소득금액 계산상 익금에 산입되어야 한다고 본 원심의 판단은 정당하고"

**미증명** (no_facts): 법원은 채무자에 대한 회사정리절차개시·파산선고가 있어도 인정이자를 익금산입한다는 법리만 판단했다. 대여의 약정 이자율(무상인지), 당좌대월이자율이나 그보다 높은 차입금 이자율 등 시가 이자율의 근거, 경제적 합리성 결여를 이 사건 사실로 말하는 구절이 없다(무상대여는 법리 문장 s16·s17에만 나온다). 특수관계는 출자비율 구절이 없어 판단 전제 a1로만 받았다. 원심(2006누30944)은 제1심 이유를 그대로 인용했고, 제1심(2006구합20204)도 상대방을 "자회사"라고만 적어(b9) 출자비율이 없으며, "법인세법상 특수관계자인 자회사들"(b42)은 평가다. 약정 이자율·당좌대월이자율·차입금 이자율, 대여일, 경제적 합리성을 말하는 인정사실도 하급심에 없어 그대로 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2007. 2. 28. 대통령령 제19891호로 개정되기 전의 것) 제88조 제1항 제6호, 제89조 제3항" -/
  f2 : w.decreeBefore = some 19891
  /-- [s22] 원문: "소외 회사가 자회사들에 대하여 보유하고 있는 이 사건 대여금채권 등" -/
  f3 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 회사와 위 자회사들 사이의 특수관계가 소멸하는 것은 아니라고 본 원심의 판단은 정당하고" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19891
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, ?_, trivial⟩⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2007Du15872
