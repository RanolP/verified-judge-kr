import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2016-01-14 선고 2013다84643 (단체교섭응낙청구·단체교섭응낙청구)

원문: precedent-kr `민사/대법원/대법원_2016-01-14_2013다84643_84650.md` (sha256 `583d8dc53db77f36…`).
문장 대장: `docs/cba32/ledger/2013다84643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Da84643

namespace I1

/-!
## 쟁점 2013다84643-1 — 보정용

법원의 결론: 개별교섭 동의가 유효하다
[s13] 원문: "2012. 2. 21. 이루어진 피고의 원고에 대한 개별교섭 동의가 유효하다고 보아"

이 판결이 스스로 세운 법리로 증명함: base_day_decision
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고와 독립당사자참가인(이하 ‘참가인’이라 한다)을 교섭요구 노동조합으로 공고한 사실" -/
  f1 : ∃ n, w.unions = some n ∧ 2 ≤ n
  /-- [s12] 원문: "공고기간을 2012. 1. 18.부터 2012. 1. 22.까지로 하여" -/
  f2 : w.noticeEndOn = some 20120122
  /-- [s12] 원문: "피고에게 이의를 신청하였으나 피고는 이의 신청에 따른 공고를 하지 않은 사실" -/
  f3 : w.objected = some true
  /-- [s12] 원문: "원고와 피고는 2012. 2. 7. 그 결정문 정본을 송달받은 사실" -/
  f4 : w.decisionServedOn = some 20120207
  /-- [s12] 원문: "피고는 2012. 2. 21. 원고에게 단체교섭을 개별교섭으로 진행하는 것에 동의한다는 통지를 한 사실" -/
  f5 : w.consentOn = some 20120221

theorem holding (w : World) (hf : Findings w) : IndividualTalks w := by
  exact ⟨hf.f1, 20120207, 20120221, Or.inl hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 2
    noticeEndOn := some 20120122
    objected := some true
    decisionServedOn := some 20120207
    consentOn := some 20120221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Da84643
