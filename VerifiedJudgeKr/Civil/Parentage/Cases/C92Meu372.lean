import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1993-07-16 선고 92므372 (양친자관계존재확인)

원문: precedent-kr `가사/대법원/대법원_1993-07-16_92므372.md` (sha256 `b4ef328e1c38a04d…`).
문장 대장: `docs/parent847/ledger/92므372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C92Meu372

namespace I1

/-!
## 쟁점 92므372-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s44] 원문: "1990.10.5.에야 제기된 이 사건 소는 출소기간을 도과하여 부적법한 것임이 명백하다"

**미증명** (no_facts): 기간은 사망을 안 날부터 세는데 원고가 양부의 사망을 언제 알았는지를 인정한 구절이 없다. 법원은 사망(1920.경)부터 70년이 지났다는 것만으로 기간이 지났다고 했다. 봉제사를 했다는 등의 사정은 원고의 주장(s10)이라 쓸 수 없고, 원고가 성년이 된 날도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "양친자관계존재확인의 소" -/
  f1 : w.suit = some .adoptive
  /-- [s21] 원문: "이사건에서처럼 피고가 되어야 할 다른 일방이 이미 사망한 경우에는 역시 친생자관계존부확인소송의 경우를 유추하여 검사를 상대로 소를 제기할 수 있다" -/
  f2 : w.defendant = some .prosecutor
  /-- [s44] 원문: "1990.10.5.에야 제기된 이 사건 소" -/
  f3 : w.filedFrom = some 19901005 ∧ w.filedBy = some 19901005

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death := by
  simp [clockOf, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .adoptive
    defendant := some .prosecutor
    filedFrom := some 19901005
    filedBy := some 19901005 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C92Meu372
