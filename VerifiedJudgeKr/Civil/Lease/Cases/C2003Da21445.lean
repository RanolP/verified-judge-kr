import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-07-22 선고 2003다21445 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2003-07-22_2003다21445.md` (sha256 `901e0a73167f95c0…`).
문장 대장: `docs/lease3/ledger/2003다21445.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2003Da21445

namespace I1

/-!
## 쟁점 2003다21445-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s13] 원문: "주택임대차보호법이 정하고 있는 우선변제권을 부여할 수 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: sham_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 임대차계약서를 작성하고 또 소외 1 운영의 회사가 부도나기 직전에 이를 알고 위 임대차계약서에 확정일자를 받아두었을 뿐이라고 봄이 상당한바" -/
  f1 : w.leased = true
  /-- [s8] 원문: "1988. 10.경부터 위 2층 주택 중 2층 부분에 거주하여 온 원고" -/
  f2 : w.premises = .dwelling

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 임대차계약서를 작성하고 또 소외 1 운영의 회사가 부도나기 직전에 이를 알고 위 임대차계약서에 확정일자를 받아두었을 뿐이라고 봄이 상당한바, 이와 같이 주택임대차로서의 우선변제권을 취득한 것처럼 외관을 만들었을 뿐 실제 주택을 주거용으로 사용·수익할 목적을 갖지 아니한 계약" -/
  a1 : w.sham

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriDefeated w := by
  exact Or.inl ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2003Da21445
