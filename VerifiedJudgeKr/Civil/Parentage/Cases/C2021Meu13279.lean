import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2024-02-08 선고 2021므13279 (인지청구)

원문: precedent-kr `가사/대법원/대법원_2024-02-08_2021므13279.md` (sha256 `8131e25cb65c12cc…`).
문장 대장: `docs/parent847/ledger/2021므13279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2021Meu13279

namespace I1

/-!
## 쟁점 2021므13279-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s22] 원문: "원고의 이 사건 소가 제소기간 내에 제기된 것으로 적법하다고 본 결론은 정당하고"

**미증명** (no_facts): 피고가 검사라는 것을 말하는 사실·판단 구절이 없다. 당사자 표시(s2)에만 있는데 절차 문장이라 출처로 쓸 수 없고, 제864조의 제소기간을 말한 구절은 피고가 누구인지 말하지 않는다. 성년이 된 날부터 세면 사망을 안 날부터의 2년이 지나기 전에 소를 냈다는 것까지만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2019. 8. 5. 이 사건 인지청구의 소를 제기하였다" -/
  f1 : w.suit = some .recognition
  /-- [s11] 원문: "원고는 혼인관계가 아닌 소외 1과 망 소외 2(이하 ‘망인’이라 한다) 사이에서 출생한 자이고" -/
  f3 : w.plaintiff = some .child
  /-- [s12] 원문: "소외 1은 원고가 미성년자인 동안 원고의 법정대리인으로서 인지청구의 소를 제기하지 않았다" -/
  f4 : w.repSued = some false
  /-- [s21] 원문: "원고가 2017. 10. 6. 성년이 되었고" -/
  f5 : w.adultOn = some 20171006
  /-- [s13] 원문: "2019. 8. 5. 이 사건 인지청구의 소를 제기하였다" -/
  f6 : w.filedFrom = some 20190805 ∧ w.filedBy = some 20190805
  /-- [s11] 원문: "망인은 2012. 2. 5. 사망하였다" -/
  f7 : w.eventOn = some 20120205

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StartNotBefore w 20171006 ∧ ∃ f, w.filedBy = some f ∧ dayNum f < dayNum (deathLimit 20171006 f) := by
  exact ⟨Or.inr (Or.inr ⟨hf.f1, hf.f3, Or.inr ⟨hf.f4, hf.f5⟩⟩), 20190805, hf.f6.2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    plaintiff := some .child
    repSued := some false
    adultOn := some 20171006
    filedFrom := some 20190805
    filedBy := some 20190805
    eventOn := some 20120205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2021Meu13279
