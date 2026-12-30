import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 수원가정법원 2021-05-27 선고 2020르2569 (인지청구)

원문: precedent-kr `가사/하급심/수원가정법원_2021-05-27_2020르2569.md` (sha256 `aa5a8431caf67f58…`).
문장 대장: `docs/parent847/ledger/2020르2569.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2020Reu2569

namespace I1

/-!
## 쟁점 2020르2569-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s20] 원문: "이 사건 소는 제소기간을 준수한 경우에 해당한다"

**미증명** (rule_gap): 이 판결은 법정대리인이 소를 냈는지 따지지 않고, 자가 소송능력을 갖춘 성년이 된 날부터 기간을 센다. 규칙은 성년이 된 날을 기산점으로 삼으려면 미성년인 동안 법정대리인이 소를 내지 않았다는 사실(repSued = some false)을 요구하는데 그런 구절이 없다. 규칙의 다른 길인 의사능력을 갖춘 날(capableOn)도 판결문에 없고, 성년이 된 날을 의사능력을 갖춘 날로 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "원고의 인지 청구는 이유 있다" -/
  f1 : w.suit = some .recognition
  /-- [s23] 원문: "원고는 망인의 친생자임이 분명하여" -/
  f2 : w.plaintiff = some .child
  /-- [s20] 원문: "원고가 2017. 10. 6. 성년에 이르렀고" -/
  f3 : w.adultOn = some 20171006
  /-- [s20] 원문: "2019. 8. 5. 이 사건 소를 제기한 사실은 기록상 분명한바" -/
  f4 : w.filedFrom = some 20190805 ∧ w.filedBy = some 20190805
  /-- [s12] 원문: "망 소외 2(2012. 2. 25. 사망하였다." -/
  f5 : w.eventOn = some 20120225

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ a f, w.adultOn = some a ∧ w.filedBy = some f ∧ dayNum f < dayNum (deathLimit a f) := by
  exact ⟨20171006, 20190805, hf.f3, hf.f4.2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    plaintiff := some .child
    adultOn := some 20171006
    filedFrom := some 20190805
    filedBy := some 20190805
    eventOn := some 20120225 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2020Reu2569
