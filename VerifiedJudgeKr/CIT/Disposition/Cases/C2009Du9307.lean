import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2011-11-10 선고 2009두9307 (근로소득세납세고지처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-11-10_2009두9307.md` (sha256 `0cf778dc388edf48…`).
문장 대장: `docs/cit67/ledger/2009두9307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2009Du9307

namespace I1

/-!
## 쟁점 2009두9307-1 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s13] 원문: "원심의 이와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2005. 5. 31. 2003 사업연도 법인세 수정신고를 하면서 이를 익금에 산입하고" -/
  f1 : w.amendedWithRecovery = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "경정이 있을 것을 미리 알게 됨으로써 이미 자기시정의 기회를 상실한 후에 행한 것" -/
  a1 : w.foreknew

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AmendmentRetentionBarred w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amendedWithRecovery := some true
    foreknew := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2009Du9307
