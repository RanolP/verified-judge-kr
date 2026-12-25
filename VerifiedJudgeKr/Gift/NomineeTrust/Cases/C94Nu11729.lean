import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1995-11-14 선고 94누11729 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-14_94누11729.md` (sha256 `b88486d8622461df…`).
원심: 광주고등법원 1994-08-18 선고 93구2802, precedent-kr `세무/하급심/광주고등법원_1994-08-18_93구2802.md` (sha256 `c12d26690e0014c9…`).
문장 대장: `docs/gift45/ledger/94누11729.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C94Nu11729

namespace I1

/-!
## 쟁점 94누11729-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "위 소외 1 등이 원고에게 이 사건 토지를 증여한 것으로 보아야 한다고 한 조치는 정당한 것으로 여겨지고"

**미증명** (rule_gap): 원심에서 원고 앞 등기일 1991. 11. 14.을 가져와 본문 요건(Deemed w)까지 부분 증명했다. 이 사건의 다툼은 조세회피 목적(단서)이고 대법원은 목적이 없었음을 인정할 증거가 없다는 원심 조치를 수긍했다(s12). 목적의 추정과 증명책임을 옮긴 규칙이 없어 ¬ NoAvoidance w를 끌어낼 수 없다. Deemed w는 다툼에 관한 판단 없이 성립하므로 증명으로 세지 않았다. 원심 a13은 투기거래에 따른 조세회피 목적이라고 적극 판단했지만 대법원은 증거 없음을 이유로 수긍했으므로 w.avoidance를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s12] 원문: "이 사건 토지" -/
  f2 : w.asset = .land
  /-- [s12] 원문: "원고의 명의를 빌려 그 소유권이전등기를 경료함에 있어서" -/
  f3 : w.record = .landRegistry
  /-- [원심 광주고등법원 1994-08-18 선고 93구2802 · a8] 원문: "1991.11.14.원고 앞으로 각 매매를 원인으로 한 소유권이전등기가 경료된 사실"
  상급심에서 파기·배척되지 않음: 당사자 사이에 다툼 없는 사실이고 상고는 조세회피 목적 법리만 다투었으며 기각됨(s12-s14) -/
  f4 : w.regDate = some 19911114

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지의 실질소유자인 소외 1, 소외 2가 원고의 명의를 빌려" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w := by
  refine ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1, hf.f4]
  · simp [Target, Lacks, hf.f2, hf.f1, hf.f4]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True
    regDate := some 19911114 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C94Nu11729
