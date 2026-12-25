import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2002-12-26 선고 2001두6227 (배당소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-26_2001두6227.md` (sha256 `d99ee4233e7d604a…`).
문장 대장: `docs/pit17/ledger/2001두6227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2001Du6227

namespace I1

/-!
## 쟁점 2001두6227-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "위와 같은 원심의 인정과 판단은 정당하고"

**미증명** (rule_gap): 같은 뜻의 말을 판단 전제로 받으면 법원의 결론(또는 그 정의)을 되풀이하게 된다. 쟁점은 주식거래가 자본감소절차의 일환(자본거래)인지인데, 그 판단을 빼면 의제배당을 말할 전제가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주주인 소외인" -/
  f1 : w.holder = true
  /-- [s8] 원문: "원고가 주주인 소외인 소유의 이 사건 주식을 매수하기에 앞서" -/
  f2 : w.soldToIssuer = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    soldToIssuer := true
    partOfReduction := True
    gain := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2001Du6227
