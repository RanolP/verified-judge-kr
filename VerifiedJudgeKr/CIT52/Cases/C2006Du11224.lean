import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-05-14 선고 2006두11224 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2006두11224.md` (sha256 `60a3827b4b801cc4…`).
문장 대장: `docs/cit52/ledger/2006두11224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du11224

namespace I1

/-!
## 쟁점 2006두11224-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s17] 원문: "이와 같은 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: deposit_pledge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "국민은행 등에게 이 사건 각 정기예금을 예치함과 동시에 담보로 제공하였고" -/
  f1 : w.form = .other
  /-- [s17] 원문: "구 법인세법 시행령(2007. 2. 28. 대통령령 제19891호로 개정되기 전의 것) 제88조 제1항 제9호" -/
  f2 : w.decreeBefore = some 19891
  /-- [s16] 원문: "원고는 소외 회사들이 위 대출금을 모두 상환할 때까지 그 유동성을 전혀 행사하지 못하였을 뿐만 아니라 소외 회사들의 채무불이행시 위 각 정기예금을 모두 상실하게 될 경제적 위험을 감수하였던 점" -/
  f3 : w.depositPledge = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고와 특수관계자인 소외 회사들" -/
  a1 : Related w
  /-- [s16] 원문: "경제적 합리성을 무시한 비정상적인 거래" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f1]
  exact Or.inr hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19891
    tiesFromTaxpayer := [.officerOrEmployee]
    depositPledge := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2006Du11224
