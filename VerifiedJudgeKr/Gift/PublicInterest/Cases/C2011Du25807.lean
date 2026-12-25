import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2014-01-29 선고 2011두25807 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-29_2011두25807.md` (sha256 `39fd640f1b696611…`).
문장 대장: `docs/gift48/ledger/2011두25807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2011Du25807

namespace I1

/-!
## 쟁점 2011두25807-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "이 사건 증여세 부과처분이 적법하다고 판단한 원심의 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: known_obstacle
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 임야를 직접 공익목적사업 등에 사용하지 아니한" -/
  f1 : w.used = some false
  /-- [s13] 원문: "절터 복원, 사찰 건축 등의 사업에 사용하려고 하였으나, 구 개발제한구역의 지정 및 관리에 관한 특별조치법(2008. 2. 29. 법률 제8852호로 개정되기 전의 것, 이하 ‘개발제한구역법’이라 한다) 제11조의 행위제한규정으로 말미암아 이 사건 임야에 사찰이나 수련장 등의 종교시설을 건축하는 것이 불가능하였던 사실" -/
  f2 : w.unusedForSameObstacle = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "법률상 장애사유를 알았거나, 설령 몰랐다고 하더라도 조금만 주의를 기울였다면" -/
  a1 : w.knewObstacle
  /-- [s14] 원문: "가까운 장래에 해소될 가능성도 거의 없었다" -/
  a2 : ¬ w.obstacleResolvable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : KnownObstacleBreach w := by
  exact ⟨hf.f1, hf.f2, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    used := some false
    unusedForSameObstacle := some true
    knewObstacle := True
    obstacleResolvable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2011Du25807
