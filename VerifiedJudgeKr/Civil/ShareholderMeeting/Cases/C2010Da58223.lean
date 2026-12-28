import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2013-02-28 선고 2010다58223 (주주총회결의무효확인)

원문: precedent-kr `민사/대법원/대법원_2013-02-28_2010다58223.md` (sha256 `f343b606577450bd…`).
문장 대장: `docs/shmeet376/ledger/2010다58223.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2010Da58223

namespace I1

/-!
## 쟁점 2010다58223-1 — 보정용

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s13] 원문: "이 사건 결의는 상법 제380조에서 말하는 결의무효확인의 소나 상법 제376조에서 정한 결의취소의 소의 대상이 되는 주주총회 결의에 해당하지 아니할 뿐만 아니라"

**미증명** (rule_gap): 단체법적 법률관계를 규율하지 않고 계약 내용 조정의 절차로 한 결의는 제376조·제380조의 소의 대상이 아니라는 법리(대상적격)와 일반 확인의 이익이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2009. 3. 30. ‘주주회원의 입장료 조정에 관한 안건’을 주주총회에 상정하여 기존의 운영위원회 결의 및 이사회 결의와 거의 동일한 내용의 이 사건 결의를 한 사실" -/
  f1 : w.meetingDate = some 20090330
  /-- [s11] 원문: "회사인 피고 또는 그 기관과 주주들 사이의 단체법적 법률관계" -/
  f2 : w.defendantCompany = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20090330
    defendantCompany := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2010Da58223
