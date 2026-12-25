import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-08-26 선고 2021도6416 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2021-08-26_2021도6416.md` (sha256 `b95d14f2c580a17e…`).
문장 대장: `docs/defamation/ledger/2021도6416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2021Do6416

namespace I1

/-!
## 쟁점 2021도6416-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s31] 원문: "그럼에도 원심은 그 판시와 같은 사정을 들어 피고인의 행위가 공공의 이익에 관한 것이라고 판단하였으니, 이러한 원심판결에는 명예훼손죄에서의 ‘공공의 이익’에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (no_facts): 게시한 내용(징계절차 회부와 개략적 징계사유, s18), 대상 피해자, 외부인 왕래가 잦은 게시 장소(s29)와 공익성 배척은 있다. 그 게시가 명예훼손 내용이라는 확정 판단(s16은 일반 서술)과 고의 판단이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "근무현장 방재실, 기계실, 관리사무실의 각 게시판에 게시되었는데" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "공익을 위해서라고 보기에는 그 공개방식이나 게시 장소가 적절하였다고 보기 어렵다" -/
  a1 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2021Do6416
