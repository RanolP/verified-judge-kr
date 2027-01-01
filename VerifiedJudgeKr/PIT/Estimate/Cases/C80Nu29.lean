import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1980-07-22 선고 80누29 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-07-22_80누29.md` (sha256 `b8f433b09f44ca4f…`).
문장 대장: `docs/pit80/ledger/80누29.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C80Nu29

namespace I1

/-!
## 쟁점 80누29-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s18] 원문: "피고가 추계방법의 선택을 잘못한 위법사유만으로서 취소를 면할 수 없을 것이니"

이 판결이 스스로 세운 법리로 증명함: peer_secondary
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "동일 업종의 다른 사업자인 소외 변종화와 권형하는 방법으로 추계조사 결정" -/
  f1 : w.usedPeer = true
  /-- [s10] 원문: "임대계약서 (동 임대계약서는 허위로 작성된 것으로 볼 수 없다)가 제출" -/
  f2 : w.otherDocuments = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "과세표준이 되는 소득금액을 계산할 수 있는 증빙서류로서 위와 같은 임대계약서" -/
  a1 : w.computable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : (¬ w.peerFallback → PeerWhenDocumented w) := by
  intro h
  exact ⟨hf.f1, hf.f2, ha.a1, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedPeer := true
    otherDocuments := true
    computable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C80Nu29
