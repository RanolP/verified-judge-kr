import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1996-12-24 선고 96마1302_1303 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_1996-12-24_96마1302_1303.md` (sha256 `b33b755940ec91ff…`).
문장 대장: `docs/seiz246/ledger/96마1302_1303.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C96Ma1302_1303

namespace I1

/-!
## 쟁점 96마1302_1303-1 — 보정용

법원의 결론: 압류금지채권이 아니다
[s10] 원문: "이 사건 예금채권 중 위 보조금이 입금된 부분은 압류가 금지된 것으로 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: deposit_converted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 피압류채권은 위 보조금교부채권 그 자체가 아니라 채무자의 제3채무자 해제농업협동조합에 대한 예금채권이고" -/
  f1 : w.kind = some .deposit
  /-- [s6] 원문: "이 사건 압류 및 추심명령 신청을 기각한 제1심의 1995. 12. 21.자 경정결정" -/
  f2 : ∃ d, w.filed = some d ∧ d ≤ 19951221

theorem holding (w : World) (hf : Findings w) : NotExempt w := by
  obtain ⟨d, hd, hle⟩ := hf.f2
  exact .depositOld hf.f1 (Or.inl ⟨d, hd, Nat.lt_of_le_of_lt hle (by decide)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    filed := some 19951221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C96Ma1302_1303
