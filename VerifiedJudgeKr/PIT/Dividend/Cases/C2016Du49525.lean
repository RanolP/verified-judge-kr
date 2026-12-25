import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2019-06-27 선고 2016두49525 (법인세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2019-06-27_2016두49525.md` (sha256 `ac4432d956207218…`).
문장 대장: `docs/pit17/ledger/2016두49525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2016Du49525

namespace I1

/-!
## 쟁점 2016두49525-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s19] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 자본거래와 자산거래의 구분에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 쟁점은 매수가 주식소각 목적인지(자본거래인지)인데, 그 판단 문장(s13)을 전제로 받으면 결론을 되풀이한다. 의제배당 전체를 말하려면 취득가액 초과 이득이 필요하지만 금액·이득 인정 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 주주인 소외 1" -/
  f1 : w.holder = true
  /-- [s11] 원문: "5,695,128,000원(주당 1,143,600원)에 매수" -/
  f2 : w.soldToIssuer = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    soldToIssuer := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2016Du49525
