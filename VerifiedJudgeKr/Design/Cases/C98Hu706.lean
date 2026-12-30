import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1999-11-26 선고 98후706 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1999-11-26_98후706.md` (sha256 `382371a7ad836346…`).
문장 대장: `docs/design33/ledger/98후706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C98Hu706

namespace I1

/-!
## 쟁점 98후706-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s20] 원문: "갑 제5호증에 표현된 의장과 유사한 의장이라고 할 것이어서 나머지 인용의장들과 대비 판단할 필요 없이 그 등록은 무효라고 할 것이다"

**미증명** (vocab_gap): 순환: 갑 제5호증 의장과 전체 심미감이 유사하고 그것이 공지되었다는 다툰 평가(similar, Public)를 받아야만 선다. 출원 전의 국내 실시이고 신규성 상실의 예외가 문제 되지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s17] 원문: "이 사건 등록의장의 등록출원 전에 2단의 수족관을 제조, 판매하여 온 사실" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s17] 원문: "2단의 수족관을 제조, 판매하여 온 사실" -/
  f3 : w.channel = some .known
  /-- [s18] 원문: "국내에서 공지되었거나 공연히 실시된 의장인, 갑 제5호증에 표현된 의장" -/
  f4 : w.place = some .domestic
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ ChannelCounts w ∧ ¬ GraceApplies w := by
  refine ⟨?_, ?_, not_grace_of_not_raised w hf.f5⟩
  · simp [BeforeFiling, hf.f1, hf.f2]
  · simp [ChannelCounts, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .known
    place := some .domestic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98후706-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "이 사건 등록의장이 신규성 및 창작성이 있다고 판단한 데에는 의장의 신규성 및 진보성의 판단에 관한 법리를 오해하고 심리를 다하지 아니한 잘못이 있고"

**미증명** (court_undetermined): 국내에서 널리 알려진 형상이어야 한다는 설명과 창작성 판단은 원심의 것이다(s13). 대법원은 갑 제5호증만으로 판단하고 이 점의 결론을 내지 않은 채 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 등록의장은 1991. 8. 27. 출원된 것이므로" -/
  f1 : w.filed = some 19910827

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19910827 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C98Hu706
