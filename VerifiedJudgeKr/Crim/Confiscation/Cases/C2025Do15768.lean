import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2026-01-15 선고 2025도15768 (범죄수익은닉의규제및처벌등에관한법률위반[상품권업체를 운영하면서 보이스피싱 또는 인터넷도박 조직의 의뢰에 따라 자금세탁을 해주고 수수료를 받은 사건])

원문: precedent-kr `형사/대법원/대법원_2026-01-15_2025도15768.md` (sha256 `f63b77a73977d3e2…`).
문장 대장: `docs/confisc48/ledger/2025도15768.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2025Do15768

namespace I1

/-!
## 쟁점 2025도15768-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s16] 원문: "같은 법 제10조, 제8조 제1항에 의한 추징 대상이 된다고 판단하였다"

**미증명** (no_facts): 수수료를 몰수할 수 없는 때(소비·예금 등)라는 구절, 피고인마다 얼마를 취득했고 그 액수가 특정된다는 구절이 없다. 대상에 들고 범죄피해재산이라는 이유로 막히지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "범죄수익은닉규제법 제8조 제1항 제3호, 제3조, 제4조에서 정한" -/
  f1 : w.basis = .poca
  /-- [s16] 원문: "피고인들에 대한 공소사실을 유죄로 판단하면서" -/
  f2 : w.crimeFact = some .convicted
  /-- [s16] 원문: "상품권 거래를 가장하는 불법자금세탁 범행을 공모하여 저지르면서 취득한 수수료" -/
  f3 : w.link = some .concealed
  /-- [s16] 원문: "불법자금세탁 범행을 공모하여 저지르면서 취득한 수수료" -/
  f4 : w.sourceCrime = some .other

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w ∧ ¬ VictimBar w := by
  refine ⟨?_, Or.inl hf.f2, ?_⟩
  · simp [ObjectOk, hf.f1, PocaObject, hf.f3]
  · simp [VictimBar, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeFact := some .convicted
    link := some .concealed
    sourceCrime := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2025Do15768
