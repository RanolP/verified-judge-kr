import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2025-06-26 선고 2025도6485 (범죄수익은닉의규제및처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2025-06-26_2025도6485.md` (sha256 `9b144d6a8990f940…`).
문장 대장: `docs/confisc48/ledger/2025도6485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2025Do6485

namespace I1

/-!
## 쟁점 2025도6485-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s17] 원문: "범죄수익은닉규제법에 따른 몰수의 대상이라고 보아야 한다"

**미증명** (no_facts): 현금이 누구의 소유인지(피고인·공범자의 것인지, 제3자의 것인지)를 말하는 구절이 없어 OwnerOk를 끌어낼 수 없다. 사위와 공모했다는 말은 공소사실 요지(s9)에만 있다. 소유를 뺀 나머지 핵심 요건만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "범죄수익은닉규제법에 따른 몰수의 대상" -/
  f1 : w.basis = .poca
  /-- [s11] 원문: "이 사건 공소사실을 유죄로 판단하면서도" -/
  f2 : w.crimeFact = some .convicted
  /-- [s11] 원문: "압수된 현금 28억 4,545만 원" -/
  f3 : w.asset = some .tangible
  /-- [s11] 원문: "압수된 현금 28억 4,545만 원" -/
  f4 : w.state = some .present
  /-- [s17] 원문: "피고인이 이를 은닉함으로써" -/
  f5 : w.link = some .concealed
  /-- [s17] 원문: "범죄단체를 조직하여 그 구성원으로 활동하는 범죄로 얻은 재산" -/
  f6 : w.sourceCrime = some .organization

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w ∧ w.state = some .present ∧ ¬ VictimBar w := by
  have hp : PocaProperty w := ⟨_, hf.f3, by simp⟩
  refine ⟨?_, Or.inl hf.f2, hf.f4, ?_⟩
  · simp [ObjectOk, hf.f1, PocaObject, hp, hf.f5]
  · simp [VictimBar, hf.f6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeFact := some .convicted
    asset := some .tangible
    state := some .present
    link := some .concealed
    sourceCrime := some .organization }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2025Do6485
