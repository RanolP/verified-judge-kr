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

**미증명** (rule_conflict): 규칙 NotPersists는 실효된 뒤 노동조합 사무실 등 편의제공 조항이면 더는 규율하지 않는다고 하므로, 이 인정사실에서는 법원과 반대쪽 결론이 나온다. 법원은 단체협약이 실효되어도 사무실 사용관계(사용대차 또는 그와 유사한 무명계약)는 그 사유만으로 종료하지 않고 제공의무가 남는다고 보았다(s29, s49-s51, 2000다3347 참조). 조항의 효력이 남는다는 것이 아니라 그에 따라 생긴 사용관계가 남는다는 것이어서, 이를 가르는 어휘와 규칙이 없다. 2022. 11. 21. 단체협약이 이미 실효되어 있었고 편의제공 조항이라는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "유효기간을 2015. 7. 1.부터 2017. 6. 30.까지로 하는 단체협약" -/
  f1 : w.agreedEnd = some 20170630
  /-- [s33] 원문: "본 협약의 유효기간이 만료되었어도 갱신 체결을 위한 교섭이 진행 중일 때에는 본 협약의 효력은 새로운 협약이 체결될 때까지 지속된다" -/
  f2 : w.ext = some .openEnded
  /-- [s35] 원문: "원고는 2021. 3. 24. 참가인에게 이 사건 단체협약의 해지를 통보하였고" -/
  f3 : w.noticeOn = some 20210324
  /-- [s37] 원문: "신사옥으로 이전한 날인 2022. 11. 21.부터 2023. 10. 30.까지 참가인에게 사무실을 제공하지 않았다" -/
  f4 : w.atDate = some 20221121
  /-- [s33] 원문: "회사는 조합에서 필요로 하는 사무실(서울 사무소 1, □□ 공장 사무소 1), 시설 및 집기, 비품, 전화, FAX, 컴퓨터 등의 이용 편의를 무상 제공한다" -/
  f5 : w.clause = some .unionFacility

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Lapsed w ∧ w.clause = some .unionFacility := by
  exact ⟨lapsed_of_notice w _ _ hf.f4 (Or.inl ⟨_, hf.f1, by decide⟩) hf.f2 hf.f3 (by decide) (by decide), hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20170630
    ext := some .openEnded
    noticeOn := some 20210324
    atDate := some 20221121
    clause := some .unionFacility }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2024GuHap52434
