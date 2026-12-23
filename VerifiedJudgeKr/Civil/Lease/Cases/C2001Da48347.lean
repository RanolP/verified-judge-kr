import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-01-11 선고 2001다48347 (건물명도등)

원문: precedent-kr `민사/대법원/대법원_2002-01-11_2001다48347.md` (sha256 `d0dec836914fe684…`).
문장 대장: `docs/lease3/ledger/2001다48347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da48347

namespace I1

/-!
## 쟁점 2001다48347-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "피고 1에 대하여 이 사건 주택의 명도를, 나머지 피고들에 대하여는 이 사건 주택으로부터의 퇴거를 구할 수 있다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면, 원심의 위와 같은 사실인정 및 판단은 모두 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 2로부터 1998. 1. 20. 이 사건 주택(○동△△△호)을 임차한 피고 1" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 주택(○동△△△호)을 임차한" -/
  f2 : w.premises = .dwelling

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 1이 1993. 6. 30.까지 매매대금을 지급하지 아니하여 이 사건 다세대주택에 관한 모든 권리를 잃게 되었으므로 소외 1의 승계인인 소외 2는" -/
  a1 : w.lessor = .nonOwner
  /-- [s10] 원문: "소외 2는 더 이상 담보권실행을 위하여 이 사건 다세대주택을 처분할 수 없게 되었다고 할 것이니" -/
  a2 : ¬ w.lessorAuthorized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppDefeated w := by
  exact Or.inr (Or.inl ⟨ha.a1, ha.a2⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    lessorAuthorized := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da48347
