import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2014-06-20 선고 2014허2184 (등록무효(디))

원문: precedent-kr `특허/하급심/특허법원_2014-06-20_2014허2184.md` (sha256 `7b80590c43761f5a…`).
문장 대장: `docs/design33/ledger/2014허2184.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2014Heo2184

namespace I1

/-!
## 쟁점 2014허2184-1 — 보정용

법원의 결론: 신규성 상실의 예외가 적용되지 않는다
[s66] 원문: "비교대상디자인 1에 대해서는 신규성상실 예외 규정이 적용될 수 없고"

**미증명** (vocab_gap): 순환: 비교대상디자인 1과 10이 동일하지 않다(¬ sameAsClaimed)는 다툰 평가를 받아야만 선다. 예외가 적용되려면 반드시 그 동일성이 있어야 한다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고는 2012. 9. 28. 특허청에 이 사건 등록디자인을 출원하면서" -/
  f1 : w.filed = some 20120928
  /-- [s38] 원문: "공개일자를 "2012. 4. 3."로 기재하였으며, 증명서류로 비교대상디자인 10이 게시된 카탈로그" -/
  f2 : w.claimedThis = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : GraceApplies w → w.sameAsClaimed := by
  rintro ⟨_, _, _, _, _, _, hc, _⟩
  rcases hc with ⟨g, hg, hge⟩ | hc | hc
  · rw [hf.f1] at hg
    cases hg
    exact absurd hge (by decide)
  · simp [hf.f2] at hc
  · exact hc

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20120928
    claimedThis := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014허2184-2 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s66] 원문: "이 사건 등록디자인은 그 출원 전에 공지된 비교대상디자인 1과 동일·유사하므로, 디자인보호법 제5조 제1항 제1호에 해당한다"

**미증명** (vocab_gap): 순환: 비교대상디자인 1에 예외가 미치지 않는다는 결론이 다툰 평가(비교대상디자인 1과 10의 동일성)에 달려 있다. 출원 전의 일이고, 국내 실시이며, 다툼 없이 유사하다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s66] 원문: "그 출원 전에 공지된 비교대상디자인 1" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s16] 원문: "노유자시설에 설치한 간이형 스프링클러의 디자인" -/
  f3 : w.channel = some .known
  /-- [s16] 원문: "충북 진천군 소재 노유자시설에 설치한" -/
  f4 : w.place = some .domestic

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s64] 원문: "원고와 피고도 양 디자인이 동일·유사한 디자인이라는 점에 관하여 다툼이 없다" -/
  a1 : w.similar

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BeforeFiling w ∧ ChannelCounts w ∧ SameOrSimilar w := by
  refine ⟨?_, ?_, Or.inr ha.a1⟩
  · simp [BeforeFiling, hf.f1, hf.f2]
  · simp [ChannelCounts, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .known
    place := some .domestic
    similar := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2014Heo2184
