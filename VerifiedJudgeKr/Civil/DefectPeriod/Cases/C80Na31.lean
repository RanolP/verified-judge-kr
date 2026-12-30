import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대구고등법원 1980-08-07 선고 80나31 (손해배상청구사건)

원문: precedent-kr `민사/하급심/대구고등법원_1980-08-07_80나31.md` (sha256 `ec9267f44b551487…`).
문장 대장: `docs/sale573/ledger/80나31.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C80Na31

namespace I1

/-!
## 쟁점 80나31-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s24] 원문: "1979. 2. 8.까지 6개월이 경과하였음은 역수상 명백하고"

**미증명** (no_facts): 1979. 2. 8. 전에 재판 외에서 보수·손해배상·해제를 요구한 일이 없다는 인정이 없다. 판결은 원고가 해제일이라고 주장하는 날이 소 제기일이라고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이를 이유로 한 피고와의 매매계약의 해제는 원고가 그 흠을 안날로부터 6개월이내에 하여야 하는바" -/
  f1 : w.basis = some .saleDefect
  /-- [s24] 원문: "이사건 소제기일임이 기록상 명백한 1979. 2. 8." -/
  f3 : w.sued = onDay 19790208
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.clause = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "1977. 10. 초순경 위험물취급 허가용량이 7,300리터에 불과하다는 것을 알게 된 사실" -/
  a1 : w.knew.by_ = some 19771010

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.demanded.notBefore = some 19790208 → Lapsed w := by
  intro h
  refine Or.inl ⟨19771010, 19790208, 6, ?_, by decide, ⟨19790208, 19790208, h, by simp [hf.f3, onDay], by decide, by decide, Or.inl rfl⟩, ?_, by decide, by simp [NoRuin, hf.f1], by simp [hf.f1], Or.inl hf.f4⟩
  · simp [StartBy, hf.f1, ha.a1]
  · simp [AtMost, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    knew := ⟨none, some 19771010⟩
    sued := onDay 19790208 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C80Na31
