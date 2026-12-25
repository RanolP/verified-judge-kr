import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2024-03-12 선고 2021두32088 (증여세부과처분취소[증여세 세무조사의 적법 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-03-12_2021두32088.md` (sha256 `e2a0a9437eb07645…`).
문장 대장: `docs/nts81/ledger/2021두32088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2021Du32088

namespace I1

/-!
## 쟁점 2021두32088-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s34] 원문: "이 사건 세무조사가 위법하고 그에 터 잡아 이루어진 이 사건 처분도 위법하다고 본 원심의 결론은 타당하고"

이 판결이 스스로 세운 법리로 증명함: counterparty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "증여세(가산세 포함)를 부과하였다" -/
  f1 : w.dispTax = .gift
  /-- [s15] 원문: "증여부분조사(이하 ‘이 사건 세무조사’라고 한다)를 실시한 결과" -/
  f2 : w.laterFormalAudit = true
  /-- [s16] 원문: "그에 따라 피고들은 원고들에게" -/
  f3 : w.basedOnAudit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고들이 이 사건 주식을 명의신탁받은 것이어서 증여세 납세의무가 성립하였다고 합리적으로 추정할 수 있었다고 보기는 어렵다" -/
  a1 : ¬ w.liablePresumed
  /-- [s33] 원문: "같은 조의 다른 호에서 정한 상대방에도 해당하지 아니하였던 것으로 보인다" -/
  a2 : ¬ w.otherCounterparty

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CounterpartyDefect w := by
  exact ⟨Or.inl hf.f1, hf.f2, ha.a1, ha.a2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .gift
    laterFormalAudit := true
    basedOnAudit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2021Du32088
