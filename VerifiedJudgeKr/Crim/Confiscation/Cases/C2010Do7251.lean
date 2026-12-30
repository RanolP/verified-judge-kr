import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2010-08-26 선고 2010도7251 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2010-08-26_2010도7251.md` (sha256 `589e5484e20aa9d7…`).
문장 대장: `docs/confisc48/ledger/2010도7251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2010Do7251

namespace I1

/-!
## 쟁점 2010도7251-1 — 검증용(사후 검증)

법원의 결론: 몰수·추징이 필요적이다
[s9] 원문: "원심의 위와 같은 판단은 앞서 본 법리 및 기록에 비추어 정당하고"

**미증명** (no_facts): 다툼은 매도 대금 추징의 당부인데, 근거 조항이 필요적이고 매도 대금이 그 대상이라는 데까지만 증명된다. 몰수할 수 없는 사정과 이 돈이 피고인에게 귀속된 경위를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "마약류관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s9] 원문: "그로 인한 수익금 전액인 3,600,000원" -/
  f2 : w.link = some .drugProceeds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ ObjectOk w := by
  exact ⟨Or.inr (Or.inl hf.f1), by simp [ObjectOk, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    link := some .drugProceeds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도7251-2 — 검증용(사후 검증)

법원의 결론: 명한 추징이 옳다(요건과 금액)
[s9] 원문: "원심의 위와 같은 판단은 앞서 본 법리 및 기록에 비추어 정당하고"

**미증명** (no_facts): 징벌적 추징이 나누지 않는다는 법리(s8)는 의약품 가액에 관한 것이다. 이 몫은 매도로 받은 수익금이라, 혼자 받았는지 공범과 나누었는지를 알아야 금액이 정해지는데 판결문에 그 구절이 없다. 명한 금액이 수익금 전액과 같다는 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "마약류관리에 관한 법률 제67조" -/
  f1 : w.basis = .drug67
  /-- [s9] 원문: "그로 인한 수익금 전액인 3,600,000원" -/
  f2 : w.total = some 3600000
  /-- [s9] 원문: "3,600,000원의 추징을 명한" -/
  f3 : w.ordered = some 3600000
  /-- [s9] 원문: "그로 인한 수익금 전액인 3,600,000원" -/
  f4 : w.link = some .drugProceeds

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    total := some 3600000
    ordered := some 3600000
    link := some .drugProceeds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2010Do7251
