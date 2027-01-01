import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2008-03-27 선고 2006다24568 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2008-03-27_2006다24568.md` (sha256 `bd7ff6de7e1b2969…`).
문장 대장: `docs/prov288/ledger/2006다24568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2006Da24568

namespace I1

/-!
## 쟁점 2006다24568-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s21] 원문: "이 사건 가압류결정의 보전의 필요성이 소멸되었다는 점을 인정하기에 부족하다고 판단하였는바, 앞서 본 법리에 비추어 볼 때 원심의 판단은 정당하고"

**미증명** (rule_gap): [순환] 본집행을 하지 못할 장애 등 다른 사정이 있는지(obstacle)가 바로 다툰 점이라 s21의 "사실상 장애가 존재하고"를 전제로 받지 않았다. 토지지분이 아파트와 상가의 부지라 낙찰될 가능성이 희박하다는 사정과 채권 회수의사를 옮길 어휘가 없다. 신청인이 든 사유가 사정변경이라는 구절도 일반 법리 문장(s19)에만 있어 ground를 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "피신청인이 이 사건 각 토지지분에 대하여 강제경매신청을 하였다가 취하한 후 현재까지 본집행에 착수하지 않고 있는 사정" -/
  f1 : w.circumstance = some .titleUnused
  /-- [s21] 원문: "이 사건 가압류결정은" -/
  f2 : w.measure = some .attachment
  /-- [s21] 원문: "이 사건 가압류결정은" -/
  f3 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    circumstance := some .titleUnused
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다24568-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s17] 원문: "제2판결에 기한 원금 5,000만 원 및 그와 청구기초의 동일성이 인정되는 지연손해금 채권에 대하여는 여전히 이 사건 가압류의 보전의 효력이 미친다고 판단하였는바, 앞서 본 법리에 비추어 볼 때 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: same_basis_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "제2판결에 기한 원금 5,000만 원 및 이에 대한 지연손해금 채권을 제외한 나머지 피보전채권은 변제 등으로 소멸" -/
  f1 : w.leftParts = [.namedPrincipal, .delayInterest]

theorem holding (w : World) (hf : Findings w) : ¬ w.exceptional → EffectRemains w := by
  intro he
  refine ⟨he, by rw [hf.f1]; exact List.mem_cons_self _ _, ?_⟩
  rw [hf.f1]
  intro p hp
  simp at hp
  exact hp.elim Or.inl fun h => Or.inr (Or.inl h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leftParts := [.namedPrincipal, .delayInterest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2006Da24568
