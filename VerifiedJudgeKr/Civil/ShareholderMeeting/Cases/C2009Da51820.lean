import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2009-11-26 선고 2009다51820 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2009-11-26_2009다51820.md` (sha256 `07c8ea0577652876…`).
문장 대장: `docs/shmeet376/ledger/2009다51820.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da51820

namespace I1

/-!
## 쟁점 2009다51820-1 — 보정용

법원의 결론: 문제된 의결권을 행사할 수 있다
[s12] 원문: "이 사건 정관조항은 강행법규에 위배되고 주주의 의결권을 부당하게 제한하는 무효의 조항이라고 판단한 다음"

**미증명** (rule_gap): 규칙에 1주 1의결권(제369조 제1항)에 반하는 정관조항의 무효와, 특수관계인의 주식을 합산하는 구 증권거래법 제191조의11의 제한이 최대주주에게만 미친다는 법리가 없다. 원고 혼자 3%를 넘는지도 판결문에 없어 제409조 제2항의 상한으로도 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사는 2008. 3. 27. 주주총회에서" -/
  f1 : w.meetingDate = some 20080327
  /-- [s11] 원문: "소외인을 감사로 선임하는 결의" -/
  f2 : w.matter = some .auditorElection
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식" -/
  f3 : w.plaintiff = some .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20080327
    matter := some .auditorElection
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다51820-2 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s12] 원문: "이 사건 결의는 결의방법에 법령에 위반한 하자가 있는 경우에 해당한다고 보아"

**미증명** (other): 순환: 취소사유(eligibleRefused)는 의결권을 행사할 수 있는 주주를 막았다는 것인데, 행사할 수 있는지(정관조항의 효력)가 바로 다툼이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사는 2008. 3. 27. 주주총회에서" -/
  f1 : w.meetingDate = some 20080327
  /-- [s11] 원문: "소외인을 감사로 선임하는 결의" -/
  f2 : w.matter = some .auditorElection
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식" -/
  f3 : w.plaintiff = some .shareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20080327
    matter := some .auditorElection
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2009Da51820
