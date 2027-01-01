import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-07-14 선고 2008두4275 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2008두4275.md` (sha256 `ac9d312bb47a53dc…`).
문장 대장: `docs/inh60/ledger/2008두4275.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du4275

namespace I2

/-!
## 쟁점 2008두4275-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고, 거기에 상고이유에서 주장하는 바와 같은 비상장주식의 평가에 관한 법리오해의 위법은 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "소외인이 2002. 9. 14. 사망함에 따라 원고들이 비상장주식인 부관훼리 주식회사(이하 ‘부관훼리’라고 한다)의 주식 618,917주(이하 ‘이 사건 주식’이라고 한다)를 상속한 사실" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "소외인이 2002. 9. 14. 사망함에 따라" -/
  f3 : w.baseDate = 20020914
  /-- [s14] 원문: "비상장주식인 부관훼리 주식회사(이하 ‘부관훼리’라고 한다)의 주식 618,917주" -/
  f4 : w.asset = .unlistedShare
  /-- [s14] 원문: "피고는 상증법 시행령 제56조 제1항 제1호의 가액에 의한 순손익가치에 따라 이 사건 주식을 평가하여 이 사건 상속세 부과처분을 한 사실" -/
  f5 : w.method = .supplementary
  /-- [s14] 원문: "피고는 상증법 시행령 제56조 제1항 제1호의 가액에 의한 순손익가치에 따라 이 사건 주식을 평가하여" -/
  f6 : w.profitBasis = some .pastThreeYears

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "부관훼리가 상증법 시행규칙 제17조의3 제1항 각 호의 어느 하나에 해당한다고 볼 증거도 없으므로" -/
  a1 : ¬ AtypicalGround w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProfitBasisRight w := by
  exact ⟨by simp [NewLaw, hf.f1], by rw [hf.f3]; decide, by rw [hf.f3]; decide, hf.f4, hf.f6, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20020914
    asset := .unlistedShare
    method := .supplementary
    profitBasis := some .pastThreeYears }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨?_⟩⟩
  simp [AtypicalGround, model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008두4275-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "이러한 원심의 판단에는 비상장주식의 평가에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 순손익액을 산정할 때 퇴직급여충당금 과소계상액을 차감해야 한다는 법리(s17)를 밝히고, 차감하지 않았더라도 위법하지 않다고 한 원심 판단을 법리오해로 파기환송했을 뿐이다. 피고가 실제로 차감하지 않았다는 점은 '차감하지 아니하였다고 하더라도'라는 가정형 구절로만 나오고, 과소계상액이 있었는지와 피고의 평가가 위법한지는 판단하지 않았다(s20: 다시 심리·판단하게 하기 위하여 환송). 또 규칙에는 순손익액 산정(시행령 제56조 제3항)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "소외인이 2002. 9. 14. 사망함에 따라 원고들이 비상장주식인 부관훼리 주식회사(이하 ‘부관훼리’라고 한다)의 주식 618,917주(이하 ‘이 사건 주식’이라고 한다)를 상속한 사실" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "소외인이 2002. 9. 14. 사망함에 따라" -/
  f3 : w.baseDate = 20020914
  /-- [s14] 원문: "비상장주식인 부관훼리 주식회사(이하 ‘부관훼리’라고 한다)의 주식 618,917주" -/
  f4 : w.asset = .unlistedShare
  /-- [s14] 원문: "피고는 상증법 시행령 제56조 제1항 제1호의 가액에 의한 순손익가치에 따라 이 사건 주식을 평가하여 이 사건 상속세 부과처분을 한 사실" -/
  f5 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20020914
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2008Du4275
