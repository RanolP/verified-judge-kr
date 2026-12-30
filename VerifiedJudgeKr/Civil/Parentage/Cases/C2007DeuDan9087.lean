import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대구지법 가정지원 2007-10-10 선고 2007드단9087 (인지)

원문: precedent-kr `가사/하급심/대구지법 가정지원_2007-10-10_2007드단9087.md` (sha256 `beceea56b45b309e…`).
문장 대장: `docs/parent847/ledger/2007드단9087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2007DeuDan9087

namespace I1

/-!
## 쟁점 2007드단9087-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s12] 원문: "원고의 이 사건 인지청구의 소는 민법 제864조에서 정한 제소기간을 준수한 것으로 본다"

**미증명** (rule_gap): 법원은 소를 내는 것이 현실적으로 가능하게 된 때, 곧 대한민국 국적을 취득한 2006. 4. 5.부터 2년을 세었다. 규칙의 기산점에는 이런 사정(제소의 현실적 불가능, 국적 취득)이 없다. 사망일 1968. 7. 8.부터 세면 기간을 지킨 것이 되지 않고, 사망을 늦게 알았다는 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "망 소외 1에 대한 이 사건 인지청구의 소를 제기하였다" -/
  f1 : w.suit = some .recognition
  /-- [s11] 원문: "검사를 상대로 인지청구의 소를 제기할 수 있는 것으로 해석하는 것이 타당하다" -/
  f2 : w.defendant = some .prosecutor
  /-- [s14] 원문: "원고는 1940. 4. 5. 경북 성주군 대가면 칠봉리에서 망 소외 1과 망 소외 2 사이에 태어났다" -/
  f3 : w.plaintiff = some .child
  /-- [s9] 원문: "2007. 5. 1.자로 이 법원에 망 소외 1에 대한 이 사건 인지청구의 소를 제기하였다" -/
  f4 : w.filedFrom = some 20070501 ∧ w.filedBy = some 20070501
  /-- [s18] 원문: "1968. 7. 8. 사망하였고" -/
  f5 : w.eventOn = some 19680708

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death ∧ StartNotBefore w 19680708 := by
  exact ⟨by simp [clockOf, hf.f1, hf.f2], Or.inr (Or.inl hf.f5)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    defendant := some .prosecutor
    plaintiff := some .child
    filedFrom := some 20070501
    filedBy := some 20070501
    eventOn := some 19680708 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2007DeuDan9087
