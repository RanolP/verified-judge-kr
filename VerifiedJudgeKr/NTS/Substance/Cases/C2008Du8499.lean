import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2012-01-19 선고 2008두8499 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-01-19_2008두8499.md` (sha256 `be59b10d25c529e7…`).
문장 대장: `docs/nts14/ledger/2008두8499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2008Du8499

namespace I1

/-!
## 쟁점 2008두8499-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "심리하여 그 실질적 귀속관계를 밝히고, 그에 따라 원고에게 이 사건 주식 등의 취득에 관하여 구 지방세법 제105조 제6항에 의한 취득세의 납세의무가 있는지를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 실질 지배·관리 여부를 "볼 여지가 상당하다"고만 하고 심리하라며 파기환송했다. 여기서 holder는 자회사, behind는 원고(모회사)다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "각 지분을 100% 소유" -/
  f1 : .holder ∈ w.titled
  /-- [s15] 원문: "그 외 직원은 전혀 없으며" -/
  f2 : w.holderNoStaff = true
  /-- [s16] 원문: "이는 원고가 그 전액을 제공한 것이다" -/
  f3 : .behind ∈ w.funded
  /-- [s31] 원문: "그 취득과 보유 및 처분도 전부 원고가 관장하였으며" -/
  f4 : .behind ∈ w.managed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "독자적으로 의사를 결정하거나 사업목적을 수행할 능력이 없는 것으로 보인다" -/
  a1 : w.holderIncapable
  /-- [s32] 원문: "오로지 구 지방세법 제105조 제6항에 의한 취득세 납세의무를 회피하기 위한 것이라고 보기에 충분하다" -/
  a2 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    funded := [.behind],
    managed := [.behind],
    holderNoStaff := true,
    holderIncapable := True,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2008Du8499
