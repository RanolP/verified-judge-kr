import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-04-23 선고 2006두19037 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2006두19037.md` (sha256 `cfaa93b982e520a0…`).
원심: 서울고등법원 2006-10-20 선고 2005누26535, precedent-kr `세무/하급심/서울고등법원_2006-10-20_2005누26535.md` (sha256 `0c9c52c663032009…`).
문장 대장: `docs/cit52/ledger/2006두19037.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du19037

namespace I2

/-!
## 쟁점 2006두19037-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "이와 같은 원심의 판단은 관계 법리와 기록에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: deposit_pledge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "상당한 금원을 낮은 이율의 정기예금에 예치한 후 이를 특수관계 법인들의 대출금에 대한 담보로 제공한 행위" -/
  f1 : w.form = .other
  /-- [s13] 원문: "원고가 담보로 제공한 정기예금은 특수관계 법인들이 대출금을 상환할 때까지 인출할 수 없어 유동성을 상실하게 되고, 대출금이 변제되지 아니할 경우 정기예금을 상실하게 되는 위험을 감수하게 되는" -/
  f2 : w.depositPledge = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고와 특수관계에 있는 법인" -/
  a1 : Related w
  /-- [s13] 원문: "경제적 합리성을 무시한 비정상적인 거래로서" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f1]
  exact Or.inr hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee]
    depositPledge := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2006Du19037
