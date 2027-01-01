import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 서울행정법원 2025-04-18 선고 2024구합52434 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2025-04-18_2024구합52434.md` (sha256 `515cedaa1deef080…`).
문장 대장: `docs/cba32/ledger/2024구합52434.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2024GuHap52434

namespace I1

/-!
## 쟁점 2024구합52434-1 — 검증용(사후 검증)

법원의 결론: 실효된 뒤에도 그 조항이 근로계약의 내용으로 남아 있다
[s50] 원문: "원고와 참가인 사이의 노동조합 사무실 사용관계가 종료하였다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "유효기간을 2015. 7. 1.부터 2017. 6. 30.까지로 하는 단체협약" -/
  f1 : w.agreedEnd = some 20170630
  /-- [s33] 원문: "본 협약의 유효기간이 만료되었어도 갱신 체결을 위한 교섭이 진행 중일 때에는 본 협약의 효력은 새로운 협약이 체결될 때까지 지속된다" -/
  f2 : w.ext = some .whileTalks
  /-- [s35] 원문: "원고는 2021. 3. 24. 참가인에게 이 사건 단체협약의 해지를 통보하였고" -/
  f3 : w.noticeOn = some 20210324
  /-- [s37] 원문: "신사옥으로 이전한 날인 2022. 11. 21.부터 2023. 10. 30.까지 참가인에게 사무실을 제공하지 않았다" -/
  f4 : w.atDate = some 20221121
  /-- [s33] 원문: "회사는 조합에서 필요로 하는 사무실(서울 사무소 1, □□ 공장 사무소 1), 시설 및 집기, 비품, 전화, FAX, 컴퓨터 등의 이용 편의를 무상 제공한다" -/
  f5 : w.clause = some .unionFacility
  /-- [s66] 원문: "원고는 참가인에게 약 20년간 노동조합 사무실을 제공해 왔는데" -/
  f6 : w.officeGiven = some true
  /-- [s51] 원문: "원고의 참가인에 대한 기존 사무실 제공에는 반환기간의 약정이 없으므로" -/
  f7 : w.officeReturnTerm = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s55] 원문: "계약이나 목적물의 성질에 의한 사용수익 종료 또는 사용수익에 족한 기간 경과 후 원고의 해지에 따라 목적물을 반환한 것이라고 할 수 없다" -/
  a1 : w.officeEnded = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeContinues w := by
  exact ⟨⟨Or.inl (lapsed_of_notice w _ _ hf.f4 (Or.inl ⟨_, hf.f1, by decide⟩) (Or.inr hf.f2) hf.f3 (by decide) (by decide)), hf.f5, hf.f6, hf.f7⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20170630
    ext := some .whileTalks
    noticeOn := some 20210324
    atDate := some 20221121
    clause := some .unionFacility
    officeGiven := some true
    officeReturnTerm := some false
    officeEnded := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2024GuHap52434
