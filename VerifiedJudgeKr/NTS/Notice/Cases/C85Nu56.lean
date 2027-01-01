import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1987-05-12 선고 85누56 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_85누56.md` (sha256 `04d138df02bb77e7…`).
문장 대장: `docs/ntc9/ledger/85누56.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C85Nu56

namespace I1

/-!
## 쟁점 85누56-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s28] 원문: "이 사건 증여세의 부과처분은 위 법령에 위배된 것으로 볼 수 밖에 없다"

이 판결이 스스로 세운 법리로 증명함: gift_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 증여세의 부과처분" -/
  f1 : w.tax = some .gift
  /-- [s23] 원문: "피고가 1983.11.15" -/
  f2 : w.noticeDate = some 19831115

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "이와 같은 계산명세가 기재되어 있지 아니함을 알 수 있고, 기록에 의하여도 피고가 이 사건 납세고지서에 이와 같은 계산명세서를 첨부하여 원고 법인에 통지하였다고 볼 자료를 찾아볼 수 없으므로" -/
  a1 : .statement ∈ w.missing

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.statement, .statement (Or.inl hf.f1) (Or.inl ⟨_, hf.f2, by decide, by decide⟩), Or.inl ha.a1, h .statement⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .gift
    noticeDate := some 19831115
    missing := [.statement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C85Nu56
