import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 부산가법 2018-05-09 선고 2017드단213414 (인지의무효)

원문: precedent-kr `가사/하급심/부산가법_2018-05-09_2017드단213414.md` (sha256 `36987da57a07d165…`).
문장 대장: `docs/parent847/ledger/2017드단213414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2017DeuDan213414

namespace I1

/-!
## 쟁점 2017드단213414-1 — hold-out(사후 검증)

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s37] 원문: "피고의 제척기간 도과 주장, 확인의 이익 부존재 주장은 모두 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 망 소외 2(다음부터 ‘망인’이라고 한다)의 모이다" -/
  f1 : w.plaintiff = some .lineal
  /-- [s11] 원문: "피고에 대한 인지신고(다음부터 ‘이 사건 인지신고’라고 한다)도 하였다" -/
  f2 : w.recognized = some true
  /-- [s17] 원문: "2015. 11. 29. 교통사고로 사망하였다" -/
  f3 : w.eventOn = some 20151129 ∧ w.parentAlive = some false
  /-- [s39] 원문: "망인은 피고의 생부가 아님이 분명하므로" -/
  f4 : w.geneticallyUnrelated = true
  /-- [s39] 원문: "이러한 사실관계에 반하여 한 이 사건 인지신고는 특별한 사정이 없는 한 무효이고, 원고는 그 확인을 구할 법률상 이익이 있다" -/
  f5 : w.suit = some .recogVoid
  /-- [s10] 원문: "2014. 12. 24. 서울 도봉구청에서 소외 1과의 혼인신고를 하였다" -/
  f6 : w.recogReportedOn = some 20141224
  /-- [s16] 원문: "사건본인 피고의 친권자 및 양육자를 원고로 지정한다" -/
  f7 : w.childMinor = some true
  /-- [s32] 원문: "망인은 이 사건 인지신고를 하면서 가정법원의 허가를 받지 않았다" -/
  f8 : w.courtPermit = some false

theorem holding (w : World) (hf : Findings w) : AdoptiveClockOff w := by
  exact ⟨hf.f5, hf.f7, hf.f8, _, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .lineal
    recognized := some true
    eventOn := some 20151129
    parentAlive := some false
    geneticallyUnrelated := true
    suit := some .recogVoid
    recogReportedOn := some 20141224
    childMinor := some true
    courtPermit := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2017DeuDan213414
