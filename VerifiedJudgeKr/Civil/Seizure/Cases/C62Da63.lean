import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1962-04-04 선고 62다63 (전부채권)

원문: precedent-kr `민사/대법원/대법원_1962-04-04_62다63.md` (sha256 `75c88fbcdca1ad47…`).
문장 대장: `docs/seiz246/ledger/62다63.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C62Da63

namespace I1

/-!
## 쟁점 62다63-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s11] 원문: "양도채권을 상호결산하여 남은 채권에 한하여 전부명령의 효력이 있다 할것이므로"

**미증명** (no_facts): 전부명령이 제3채무자와 채무자에게 송달되었다는 인정사실 구절이 없다(ServedThird, 구법의 Settled를 세울 수 없음). 명령을 받은 날만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1959. 12. 2.에 2,438,100환을 권면액으로 하는 채권압류와 전부명령을 받았으나" -/
  f1 : w.ordered = some 19591202
  /-- [s9] 원문: "2,438,100환을 권면액으로 하는 채권압류와 전부명령을 받았으나" -/
  f2 : w.seized = some 2438100
  /-- [s9] 원문: "소외 회사의 피고에 대한 채권은 공사금 1,470,000환 차액 보증금 1,530,000환이 남은바" -/
  f3 : w.claim = some .present
  /-- [s9] 원문: "채권압류와 전부명령을 받았으나" -/
  f4 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ OldProcedure w ∧ ClaimFit w := by
  exact ⟨hf.f4, Or.inl (Or.inr (Or.inl ⟨_, hf.f1, by decide⟩)), Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19591202
    seized := some 2438100
    claim := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C62Da63
