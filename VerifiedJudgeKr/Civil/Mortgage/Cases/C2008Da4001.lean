import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2009-02-26 선고 2008다4001 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-02-26_2008다4001.md` (sha256 `ef90df0a07b89a6e…`).
문장 대장: `docs/mort360/ledger/2008다4001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2008Da4001

namespace I1

/-!
## 쟁점 2008다4001-1 — 보정용

법원의 결론: 최고액을 넘는 채권도 근저당권자가 배당받는다
[s8] 원문: "이러한 원심 판단에는 근저당권의 채권최고액을 초과하는 채권액에 대한 배당에 관한 법리를 오해함으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (no_facts): 이 사건의 근저당권설정자가 채무자와 같은 사람이라는 인정사실 구절이 없다. "근저당권설정자와 채무자가 동일한 경우"(s7)는 일반 법리 문장이고, 이 사건을 말하는 s8은 "근저당권설정자"라고만 한다. 나머지 요건만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "매각대금 중 근저당권의 채권최고액" -/
  f1 : w.kind = some .keun
  /-- [s8] 원문: "근저당권자의 채권최고액을 초과하는 채무" -/
  f2 : w.overMax = some true
  /-- [s8] 원문: "매각대금 중 근저당권의 채권최고액 및 다른 배당요구채권에 배당하고 남은 잔여금을 근저당권자의 채권최고액을 초과하는 채무의 변제에 충당하지 아니하고 근저당권설정자에게 배당한" -/
  f3 : w.rivals = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.kind = some .keun ∧ OverMax w ∧ w.rivals = some false := by
  exact ⟨hf.f1, Or.inl hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    overMax := some true
    rivals := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2008Da4001
