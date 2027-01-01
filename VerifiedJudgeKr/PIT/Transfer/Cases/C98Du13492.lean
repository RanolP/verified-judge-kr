import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-10-27 선고 98두13492 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-27_98두13492.md` (sha256 `0a9bbabca24a1cde…`).
문장 대장: `docs/pit88/ledger/98두13492.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du13492

namespace I1

/-!
## 쟁점 98두13492-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법"

이 판결이 스스로 세운 법리로 증명함: permit_same_contract, permit_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "매도한다는 계약" -/
  f1 : w.form = some .sale
  /-- [s6] 원문: "원고 등은 제1차 계약에 관하여는 토지거래계약허가를 받은 바가 없었고, 1994. 12. 31. 이 사건 토지에 관하여 원고 등 명의로 소유권이전등기를 경료한 후 제2차 계약에 관한 토지거래계약허가를 받아" -/
  f2 : w.voidCause = some .permitForOtherContract

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "소외 3 외 229명과의 사이에 새로운 매매계약을 체결한 것으로 보아야 할 것" -/
  a1 : w.registeredToBuyer = false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Transfer w := by
  intro h
  exact h.2.2.1 (Or.inr ⟨Or.inr ⟨_, hf.f2⟩, fun e => by simp [ha.a1] at e⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .sale
    voidCause := some .permitForOtherContract }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du13492
