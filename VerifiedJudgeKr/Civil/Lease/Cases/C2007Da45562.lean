import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-11-15 선고 2007다45562 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-11-15_2007다45562.md` (sha256 `2721fd40411ce4a8…`).
문장 대장: `docs/lease3/ledger/2007다45562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da45562

namespace I1

/-!
## 쟁점 2007다45562-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "소외 1이 정당한 소액임차인임을 전제로 소외 1에게 1,400만 원을 배당하는 것으로 작성된 이 사건 배당표는 부당하다고 판단한 후"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "허위의 임대차계약을 체결한" -/
  f1 : w.leased = true
  /-- [s12] 원문: "소외 2 소유의 이 사건 다가구주택의 일부" -/
  f2 : w.premises = .dwelling

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소외 2 소유의 이 사건 다가구주택의 일부를 실제로 임차하였다고 보이지 아니하고, 위 다가구주택에 관한 부동산임의경매절차에서 배당을 받기 위한 목적으로 허위의 임대차계약을 체결한 가장임차인으로 봄이 상당하므로" -/
  a1 : w.sham

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SmallDefeated w := by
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

namespace I2

/-!
## 쟁점 2007다45562-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원고와 소외 3의 우선변제 순위의 선후에 관한 심리를 다하지 아니한 위법이 있고"

**미증명** (court_undetermined): 대법원은 원고와 소외 3이 대항요건과 확정일자를 최종적으로 갖춘 때의 선후를 심리하지 않았다는 이유로 파기환송했을 뿐, 원고의 확정일자 우선변제권이 소외 3보다 앞서는지 결론을 내지 않았다. 원고의 인도일·주민등록일·확정일자를 말하는 구절도 없다. 확정일자 임차인 서로 사이의 순위와 소액임차인 일정액 배당 뒤 나머지 보증금의 배당은 규칙에도 없다.
-/

end I2

end VJK.Civil.Lease.Cases.C2007Da45562
