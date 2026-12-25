import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1999-11-26 선고 98두10738 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-11-26_98두10738.md` (sha256 `cefcdd6271fdfaed…`).
문장 대장: `docs/ntc9/ledger/98두10738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C98Du10738

namespace I1

/-!
## 쟁점 98두10738-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s11] 원문: "이 사건 납세고지는 적법한 납세고지라고 할 수 없음에도"

이 판결이 스스로 세운 법리로 증명함: gift_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "증여세의 납세고지서" -/
  f1 : w.tax = some .gift
  /-- [s10] 원문: "법률 제5193호로 전문 개정되기 전의 것" -/
  f2 : w.lawBefore = some 5193

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 납세고지서에는 이러한 과세표준과 세액의 계산명세가 기재되거나 그 계산명세서가 첨부되어 있다고 볼 수 없을" -/
  a1 : .statement ∈ w.missing
  /-- [s10] 원문: "하자가 보완 내지 치유되었다고 인정할 만한 자료도 찾아 볼 수 없다" -/
  a2 : .statement ∈ w.priorLacks

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Defective w := by
  exact ⟨.statement, .statement (Or.inl hf.f1) (Or.inr hf.f2), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    lawBefore := some 5193
    missing := [.statement]
    priorLacks := [.statement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C98Du10738
