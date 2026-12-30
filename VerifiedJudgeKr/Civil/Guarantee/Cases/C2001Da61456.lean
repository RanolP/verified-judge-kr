import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2003-10-24 선고 2001다61456 (파산채권확정)

원문: precedent-kr `민사/대법원/대법원_2003-10-24_2001다61456.md` (sha256 `ebe128adc83e7dee…`).
문장 대장: `docs/guar428/ledger/2001다61456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2001Da61456

namespace I1

/-!
## 쟁점 2001다61456-1 — 검증용(사후 검증)

법원의 결론: 주채무의 변경이 있어도 보증채무가 소멸하지 않았다
[s16] 원문: "이 사건 제1 어음상 채무에 대한 민사상 보증의 효력 역시 새로이 개서된 어음의 어음금채무에 대하여 존속하는 것으로 봄이 상당하다고 할 것이다"

**미증명** (rule_gap): 어음개서로 구어음 채무가 소멸해도 신어음 채무와 실질적으로 같으면 민사상 보증이 존속한다는 법리(s14)가 규칙에 없다. 법원이 든 이유인 실질적 동일성(¬ w.identityLost)을 받아 증명하면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 3 회사는 1997. 6. 13. 파산회사로부터 소외 3 회사 발행의 액면 80억 원, 지급기일 1997. 9. 11.인 약속어음 1매(은행 등의 지급보증을 받은 바 없음. 이하 ‘이 사건 제1 어음’이라 한다)를 할인율 연 11.5%를 적용하여 할인받았고, 파산회사는 같은 날 원고에게 위 어음을 할인율 연 11%를 적용하여 할인한 금액으로 매도하였는데, 이 때 이 사건 제1 어음은 파산회사가 보관하면서 어음관리계좌(CMA)로 이를 관리하고 원고에게는 이 사건 제1 어음이 보관되었음을 기입한 어음보관통장을 교부함과 동시에 이 사건 제1 어음의 내역 및 할인 이자를 공제한 실 매도금액이 기재된 자유화매출계산서(갑 5호증의 1)의 배서/보증란에 파산회사의 기명·날인을 하여 교부하였으며" -/
  f1 : w.madeOn = 19970613

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 19970613 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2001Da61456
