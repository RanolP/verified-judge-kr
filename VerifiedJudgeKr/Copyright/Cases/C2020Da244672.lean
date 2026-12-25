import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-06-03 선고 2020다244672 (손해배상(기)[음반제작사이자 연예기획사인 원고가 가수 겸 작곡가인 피고를 상대로 원고가 제작한 음악파일에 관한 음반제작자로서의 저작인접권 등 침해를 원인으로 한 손해배상을 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2021-06-03_2020다244672.md` (sha256 `4695738e7c35442f…`).
문장 대장: `docs/copyright/ledger/2020다244672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2020Da244672

namespace I1

/-!
## 쟁점 2020다244672-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s18] 원문: "원고의 복제권을 침해하였다고 볼 수 있다"

**미증명** (rule_gap): 다툼은 원심이 부정한 손해의 발생이다(s20). 원본을 보유해도 정당한 대가 상당의 손해가 생긴다는 점은 s19에 이 사건에 대한 "볼 여지"로만 적혀 있고 일반 법리가 아니어서 규칙으로 만들지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 자신의 기획과 비용부담하에 원심 판시 이 사건 각 음반을 제작, 발행하였다" -/
  f1 : w.claimantProducedRecording
  /-- [s14] 원문: "이 사건 MR파일을 외장 하드디스크에 다운로드 받아 갔다" -/
  f2 : w.downloadedRecording

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasRight w .reproduction ∧ Uses w .reproduction := by
  exact ⟨.phonogramProducer hf.f1 (Or.inl rfl), .downloaded hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantProducedRecording := True
    downloadedRecording := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2020Da244672
