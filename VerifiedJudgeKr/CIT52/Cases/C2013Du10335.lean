import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2013-09-27 선고 2013두10335 (법인세 경정청구 거부처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-27_2013두10335.md` (sha256 `6fdc35d4cbbe9e5a…`).
문장 대장: `docs/cit52/ledger/2013두10335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2013Du10335

namespace I1

/-!
## 쟁점 2013두10335-1 — 보정용

법원의 결론: 부인하지 않는다
[s10] 원문: "이 사건 처분이 위법하다고 판단하였는바, 앞서 본 법리와 기록에 비추어 보면 원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 포괄적으로 양수한 자산은 전체 거래가격과 전체 시가를 비교해야 하고(s8), 시가의 증명책임은 과세관청에 있는데(s9) 사업부문 전체의 시가 증명이 부족하다는 이유로 부인하지 않았다. 규칙에는 포괄양수의 비교 단위와 증명책임 법리가 없다. '시가 증명이 부족하다'는 것은 '시가보다 높지 않다'(¬ Above w)는 판단이 아니어서 전제로 받지 않았고, 무수익 자산이 아니라는 구절(¬ w.noYield)도, 특수관계·경제적 합리성에 관한 구절도 없어 ¬ Denied w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "원고가 주식회사 옥시로부터 이 사건 사업부문 전체를 포괄적으로 양수한 것이 아니라 각 사업부문을 구성하는 개별 자산·부채를 별도로 양수한 것이라는 사실을 인정하기에 부족하여" -/
  f3 : w.form = .purchase

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .purchase }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2013Du10335
