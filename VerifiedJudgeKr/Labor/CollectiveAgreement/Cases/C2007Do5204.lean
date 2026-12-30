import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2007-12-28 선고 2007도5204 (업무방해·폭력행위등처벌에관한법률위반(공동주거침입))

원문: precedent-kr `형사/대법원/대법원_2007-12-28_2007도5204.md` (sha256 `d8d76acde29de8f2…`).
문장 대장: `docs/cba32/ledger/2007도5204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2007Do5204

namespace I1

/-!
## 쟁점 2007도5204-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않아 점거·출입이 죄가 되지 않는다
[s25] 원문: "퇴거불응죄가 성립하지 아니한다"

**미증명** (other): 순환: 직장폐쇄가 대항·방위 수단으로 상당한지(defensive)와 회의실 점거가 정당한 쟁의행위였는지(entryLawful)가 모두 이 사건에서 다툰 점이다. 협회의 소극적 교섭태도, 파업 4시간 만의 폐쇄, 현저한 지장의 부재에서 방어성을 부정하는 규칙이 없다. 직장폐쇄와 상관없이 부분적·병존적 점거이면 퇴거요구에 응할 의무가 없다는 별도의 이유(s27)도 규칙에 없다. 파업 뒤의 직장폐쇄라는 점과 퇴거요구에 응하지 않고 사업장에 머문 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 노동조합지부가 파업에 돌입한 지 불과 4시간 만에 협회가 바로 직장폐쇄 조치를 취한 것" -/
  f1 : w.lockoutAfterStrike = some true
  /-- [s23] 원문: "협회측의 퇴거요구에 불응함으로써" -/
  f2 : w.evictionAsked = some true
  /-- [s23] 원문: "협회측의 퇴거요구에 불응함으로써" -/
  f3 : w.stayed = some true
  /-- [s15] 원문: "이 사건 회의실은 전체 약 40평의 협회 사무실 내부에 칸막이로 구분되어 있는 약 15평의 공간으로서" -/
  f4 : w.place = some .workplace

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w ∧ w.evictionAsked = some true ∧ w.stayed = some true ∧ w.place = some .workplace := by
  exact ⟨Or.inl hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutAfterStrike := some true
    evictionAsked := some true
    stayed := some true
    place := some .workplace }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007도5204-2 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s18] 원문: "위와 같은 신고절차의 미준수만을 이유로 그 정당성을 부정할 수는 없다고 할 것이다"

**미증명** (no_facts): 쟁의행위를 시작한 날이 판결문에 없어 MediationDone의 적용 법률을 정할 수 없고, 투표의 찬성 수나 과반수 찬성, 투표 단위를 말하는 구절도 없어 VoteOk가 서지 않는다. 다툰 점인 시행령 제17조의 쟁의행위 서면신고를 하지 않은 것이 정당성에 미치는 영향도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "서울지방노동위원회에서 조정을 시도하였으나 결국 조정이 불성립되었다" -/
  f1 : w.mediationClosed = some true
  /-- [s14] 원문: "조합원들에 대한 쟁의행위 찬반투표를 거치는 등의 절차를 밟았다" -/
  f2 : w.voteHeld = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mediationClosed := some true
    voteHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2007Do5204
