import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-06-13 선고 2018다261322 (주주지위부존재확인등[주주총회 결의의 존부 또는 효력을 다투는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-06-13_2018다261322.md` (sha256 `a88b7c1e1cd7799f…`).
문장 대장: `docs/shmeet376/ledger/2018다261322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2018Da261322

namespace I1

/-!
## 쟁점 2018다261322-1 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s60] 원문: "이 사건 주주총회 결의에는 그 결의가 존재한다고 볼 수 없을 정도의 중대한 하자가 있다."

이 판결이 스스로 세운 법리로 증명함: most_unnotified, prior_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고 설립 당시 피고가 발행한 주식 10,000주" -/
  f1 : w.total = some 10000
  /-- [s41] 원문: "2014. 12. 3. 원고에 대한 소집통지 없이 임시주주총회를 개최하였다" -/
  f2 : w.held = some true
  /-- [s41] 원문: "피고는 2014. 12. 3. 원고에 대한 소집통지 없이 임시주주총회를 개최하였다" -/
  f3 : w.meetingDate = some 20141203
  /-- [s34] 원문: "피고 설립 당시 피고의 2011. 1. 25. 자 주주명부에는 원고가 이 사건 주식을, 소외 1이 3,000주를 각 보유한 것으로 기재되어 있었다" -/
  f4 : w.priorRegistered = some true
  /-- [s52] 원문: "피고는 피고 보조참가인이 원고로부터 이 사건 주식을 취득하지 않았음에도 명의개서를 청구한다는 사실을 알고 있었고, 피고 보조참가인은 원고로부터 이 사건 주식을 취득하였다는 사실에 관하여 아무런 증명을 하지 않았음에도 피고 보조참가인 명의로 이 사건 주식에 관한 명의개서를 하였다" -/
  f5 : w.renamedUnproven = some true
  /-- [s20] 원문: "피고 설립 당시 피고가 발행한 주식 10,000주 중 7,000주" -/
  f6 : w.holderShares = some 7000
  /-- [s41] 원문: "피고는 2014. 12. 3. 원고에 대한 소집통지 없이 임시주주총회를 개최하였다" -/
  f7 : w.unnotified = some true
  /-- [s57] 원문: "그 주주명부는 피고 설립 시 주식인수에 따른 주주를 기재한 것" -/
  f8 : w.transferee = some false
  /-- [s42] 원문: "당시 피고의 주주명부에 주주로 기재되어 있던 소외 1, 피고 보조참가인이 참석하여" -/
  f9 : w.holderAttended = some false
  /-- [s34] 원문: "원고가 이 사건 주식을, 소외 1이 3,000주를 각 보유한 것으로 기재되어 있었다" -/
  f10 : w.soleShareholder = some false

theorem holding (w : World) (hf : Findings w) : HolderOmittedNonexistent w := by
  exact ⟨⟨⟨hf.f8, hf.f4, hf.f5⟩, hf.f7, 7000, 10000, hf.f6, hf.f1, by decide, by decide⟩, hf.f9, hf.f10⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    total := some 10000
    held := some true
    meetingDate := some 20141203
    priorRegistered := some true
    renamedUnproven := some true
    holderShares := some 7000
    transferee := some false
    unnotified := some true
    holderAttended := some false
    soleShareholder := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다261322-2 — 검증용(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s15] 원문: "그 결의의 부존재 확인을 구할 확인의 이익이 없다."

이 판결이 스스로 세운 법리로 증명함: no_trace
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 주주총회에서는 ‘감사 선임의 건’에 관한 사항을 결의하였을 뿐" -/
  f1 : w.matter = some .auditorElection
  /-- [s15] 원문: "원고가 부존재확인을 구하는 원심 판시 별지 목록 제4항 기재 결의" -/
  f2 : w.suitKind = some .declare
  /-- [s15] 원문: "그 존재를 인정할 외관적 징표를 찾아볼 수 없는" -/
  f3 : w.trace = some false

theorem holding (w : World) (hf : Findings w) : NoTrace w := by
  exact ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .auditorElection
    suitKind := some .declare
    trace := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2018Da261322
