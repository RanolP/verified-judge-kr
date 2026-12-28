import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2004-12-23 선고 2002후2969 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2004-12-23_2002후2969.md` (sha256 `3317bae5cfafe496…`).
문장 대장: `docs/design33/ledger/2002후2969.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2002Hu2969

namespace I1

/-!
## 쟁점 2002후2969-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s14] 원문: "의장법 제5조 제1항 제1호에 위반하여 등록된 것으로서 그 등록을 무효로 하여야 한다"

**미증명** (vocab_gap): 순환: 시험 설치된 표지판이 불특정 다수인이 인식할 수 있는 상태에 놓였다는 평가(openToPublic)를 받아야 공지가 선다. 피고가 다툰 바로 그 점이다. 철도청에 시험 설치한 것이어서 동종업자 납품의 법리로도 풀리지 않는다. 출원 전 국내에서의 일이고 형상이 동일하며 예외가 적용되지 않는다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 등록의장의 출원일 이전인 1999. 8. 20." -/
  f1 : w.priorBeforeFiling = some true
  /-- [s12] 원문: "1999. 8. 20. 철도청 대전 보선(保線) 사무소의 의뢰를 받아" -/
  f2 : w.priorDate = some 19990820
  /-- [s12] 원문: "경부선 하행선 조치원에서 부강역 사이 2㎞ 구간에 시험 설치한 사실" -/
  f3 : w.channel = some .known
  /-- [s12] 원문: "경부선 하행선 조치원에서 부강역 사이 2㎞ 구간" -/
  f4 : w.place = some .domestic
  /-- [s12] 원문: "이 사건 등록의장과 동일한 형상과 모양으로 된 표지판" -/
  f5 : w.sameShape = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.priority = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ SameOrSimilar w ∧ ¬ GraceApplies w := by
  refine ⟨?_, ?_, Or.inl hf.f5, not_grace_of_not_raised w hf.f7⟩
  · simp [BeforeFiling, hf.f6, hf.f1]
  · simp [ChannelCounts, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    priorDate := some 19990820
    channel := some .known
    place := some .domestic
    sameShape := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2002Hu2969
