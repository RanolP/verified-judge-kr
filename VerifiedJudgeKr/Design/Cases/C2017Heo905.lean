import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2017-08-11 선고 2017허905 (등록무효(디))

원문: precedent-kr `특허/하급심/특허법원_2017-08-11_2017허905.md` (sha256 `c1c8fa3a16b7a730…`).
문장 대장: `docs/design33/ledger/2017허905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2017Heo905

namespace I1

/-!
## 쟁점 2017허905-1 — 보정용

법원의 결론: 신규성 상실의 예외가 적용된다
[s52] 원문: "디자인보호법 제36조 제1항에 따라 위 2015. 6. 15.자 공지에도 불구하고 그 신규성이 상실되지 않으므로"

**미증명** (no_facts): 조약·법률에 따른 출원공개나 등록공고로 공개된 것이 아니라는 말이 판결문에 없고, 출원공개라는 말이 인용 조문(s29)에 나와 "전체에 표기 없음"도 쓸 수 없다. 그 단서에 걸리지 않으면 예외가 적용된다는 데까지 평가 전제 없이 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "2015. 7. 2. 출원되었다고 봄이 옳다" -/
  f1 : w.filed = some 20150702
  /-- [s34] 원문: "2015. 6. 15. 중국 인터넷 쇼핑몰 ‘알리바바 닷컴’에 게재한 사실을 넉넉히 인정할 수 있으므로" -/
  f2 : w.firstDisclosed = some 20150615
  /-- [s51] 원문: "답변서를 제출하면서 신규성 상실 예외를 증명할 수 있는 서류를 특허심판원장에게 제출한 사실" -/
  f3 : w.statedLater = some .invalidityAnswer
  /-- [s51] 원문: "답변서를 제출하면서 신규성 상실 예외를 증명할 수 있는 서류를 특허심판원장에게 제출한 사실" -/
  f4 : w.graceInvoked = some true
  /-- [s51] 원문: "이 사건 회사가 이 사건 등록디자인과 동일한 공지디자인 1을 최초로 인터넷 쇼핑몰에 게재한" -/
  f5 : w.ownDesign = some true
  /-- [s51] 원문: "이 사건 회사가 이 사건 등록디자인과 동일한 공지디자인 1을 최초로 인터넷 쇼핑몰에 게재한 2015. 6. 15.부터 6개월 이내인 2015. 7. 2.에 우리나라 특허청에 그에 관하여 디자인등록출원을 하였고, 2016. 1. 18. 그 디자인권이 설정등록된 사실, 그 후 2016. 3. 8. 피고 앞으로 디자인권이 이전등록된 사실, 한편 피고는 원고로부터 이 사건 등록무효심판이 제기되자 답변서를 제출하면서 신규성 상실 예외를 증명할 수 있는 서류를 특허심판원장에게 제출한 사실" -/
  f6 : w.claimedThis = some true
  /-- [s51] 원문: "최초로 인터넷 쇼핑몰에 게재한" -/
  f7 : w.channel = some .online
  /-- [s51] 원문: "최초로 인터넷 쇼핑몰에 게재한" -/
  f8 : w.openWebPosting = true
  /-- [s34] 원문: "2015. 6. 15. 중국 인터넷 쇼핑몰 ‘알리바바 닷컴’에 게재한 사실을 넉넉히 인정할 수 있으므로" -/
  f9 : w.priorDate = some 20150615

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.officialPublication ≠ some true → GraceApplies w := by
  intro ho
  refine ⟨⟨_, hf.f1, by decide⟩, hf.f4, hf.f5, Or.inl ⟨_, hf.f1, by decide⟩, ⟨_, _, hf.f1, hf.f2, by decide, Or.inl (by decide), ?_⟩,
    ⟨_, hf.f1, Or.inr (Or.inr (Or.inl ⟨by decide, by simp [hf.f3]⟩))⟩, Or.inr (Or.inl hf.f6), Or.inr ho⟩
  intro p hp
  rw [hf.f9] at hp
  cases hp
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20150702
    firstDisclosed := some 20150615
    statedLater := some .invalidityAnswer
    graceInvoked := some true
    ownDesign := some true
    claimedThis := some true
    channel := some .online
    openWebPosting := true
    priorDate := some 20150615 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017허905-2 — 보정용

법원의 결론: 신규성 상실의 예외가 적용된다
[s46] 원문: "후속 2회의 공지에도 불구하고, 이 사건 등록디자인에 대하여는 신규성 상실 예외규정이 적용된다고 할 것이다"

**미증명** (vocab_gap): 순환: 후속 공지디자인 2, 3이 공지디자인 1과 실질적으로 동일하다(sameAsClaimed)는 법원의 평가를 받아야만 선다. 원고가 다투지 않은 것은 후속 공지가 최초 공지에 기초했다는 점뿐이고, 동일성에 다툼이 없었다는 말은 없다. 최초 공지일부터 센 기간과 절차만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "2015. 7. 2. 출원되었다고 봄이 옳다" -/
  f1 : w.filed = some 20150702
  /-- [s41] 원문: "그 출원인인 이 사건 회사에 의하여 2015. 6. 15. 최초 공지된" -/
  f2 : w.firstDisclosed = some 20150615
  /-- [s51] 원문: "답변서를 제출하면서 신규성 상실 예외를 증명할 수 있는 서류를 특허심판원장에게 제출한 사실" -/
  f3 : w.statedLater = some .invalidityAnswer
  /-- [s47] 원문: "공지디자인 2가 게재된 시점은 위 공지디자인 1의 최초 공지일로부터 13일 후인 2015. 6. 28.이고, 공지디자인 3이 게재된 시점은 위 최초 공지일부터 16일 후인 2015. 7. 1.이다" -/
  f4 : w.priorDate = some 20150628 ∨ w.priorDate = some 20150701

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InGracePeriod w ∧ GraceProcedure w := by
  refine ⟨⟨_, _, hf.f1, hf.f2, by decide, Or.inl (by decide), ?_⟩, ⟨_, hf.f1, Or.inr (Or.inr (Or.inl ⟨by decide, by simp [hf.f3]⟩))⟩⟩
  intro p hp
  rcases hf.f4 with h | h <;> rw [h] at hp <;> cases hp <;> decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20150702
    firstDisclosed := some 20150615
    statedLater := some .invalidityAnswer
    priorDate := some 20150628 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2017Heo905
