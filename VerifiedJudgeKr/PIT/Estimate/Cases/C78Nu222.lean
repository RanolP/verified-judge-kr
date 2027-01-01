import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1979-04-10 선고 78누222 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-04-10_78누222.md` (sha256 `37612452c521b316…`).
문장 대장: `docs/pit80/ledger/78누222.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C78Nu222

namespace I2

/-!
## 쟁점 78누222-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s20] 원문: "법인세 과세표준액을 결정하였음은 옳다고 하였어야 할 것이었음에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "동업자권형의 방법에 의하여 영업세 과세표준액을 추계결정" -/
  f1 : w.vatBaseByPeer = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고 법인의 장부와 증빙서류의 내용이 미비 또는 허위이어서" -/
  a1 : w.booksDefective

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CorpFollowsVat w := by
  exact ⟨ha.a1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booksDefective := True
    vatBaseByPeer := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C78Nu222
