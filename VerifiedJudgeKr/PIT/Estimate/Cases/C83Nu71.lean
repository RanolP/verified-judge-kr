import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-05-10 선고 83누71 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-05-10_83누71.md` (sha256 `1d2deab906cdddd3…`).
문장 대장: `docs/pit80/ledger/83누71.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C83Nu71

namespace I1

/-!
## 쟁점 83누71-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s10] 원문: "합리성과 타당성을 결여하여 위법하다고 판단하였음은 정당하다"

이 판결이 스스로 세운 법리로 증명함: peer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "동업자권형의 방법에 의하여 원고의 이 사건 과세소득을 추계한 것" -/
  f1 : w.usedPeer = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고와 대비한 동업자의 소득금액이 실지조사에 의하여 제대로 산정되었다거나 그밖에 합리적이고 타당성 있는 근거에 의하여 산정되었음에 대한 주장입증이 없다" -/
  a1 : w.peerBasisUnproven = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PeerUnverified w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedPeer := true
    peerBasisUnproven := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C83Nu71
