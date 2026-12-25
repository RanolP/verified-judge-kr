import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1989-06-13 선고 88누5273 (양도소득세등부과처분취)

원문: precedent-kr `세무/대법원/대법원_1989-06-13_88누5273.md` (sha256 `fe4e8d960f337e60…`).
문장 대장: `docs/pit101/ledger/88누5273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C88Nu5273

namespace I1

/-!
## 쟁점 88누5273-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s13] 원문: "부당행위계산의 부인대상에 해당한다고 판단한 조치는 수긍"

**미증명** (rule_gap): 원고들이 상대방 회사 주식의 대부분을 매수했다는 사실(s8)은 있으나 지분율 수치가 없다. 감정가액은 둘 있다(s8). 1983.12.26. 감정은 토지 감정액이 양도대금과 같고, 1984.6.14. 감정은 대금 확정 뒤의 것이라 대법원이 기준으로 삼은 것을 잘못이라 했다(s12). 법원이 근거로 든 것은 양도대금이 시가표준액보다 적다는 하한 비교(s13)인데, 시가표준액을 시가의 하한으로 쓰는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제55조" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "1983.12.22." -/
  f2 : w.actDate = some 19831222
  /-- [s8] 원문: "자산, 부채를 양도" -/
  f3 : w.deal = .sale
  /-- [s13] 원문: "양도대금 472,605,000원" -/
  f4 : w.price = 472605000
  /-- [s8] 원문: "1983.12.26. 현재시가로 토지는 금 472,605,000원" -/
  f5 : w.appraisals = [472605000]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    actDate := some 19831222
    deal := .sale
    price := 472605000
    appraisals := [472605000] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C88Nu5273
