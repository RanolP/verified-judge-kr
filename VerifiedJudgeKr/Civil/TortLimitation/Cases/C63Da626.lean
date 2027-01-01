import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1963-11-07 선고 63다626 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1963-11-07_63다626.md` (sha256 `7d4cca25339f9b12…`).
문장 대장: `docs/tort766/ledger/63다626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C63Da626

namespace I1

/-!
## 쟁점 63다626-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s10] 원문: "소멸시효가 완성되기 전의 재판상의 청구가 되어 소멸시효의 항변은 이유 없다 할 것이니"

이 판결이 스스로 세운 법리로 증명함: wrongful_injunction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 피고에게 대하여 1962.12.10에 이 사건 손해배상청구를 한 것이 명백하므로" -/
  f1 : w.claimDate = some 19621210
  /-- [s10] 원문: "원고가 가처분 목적물에 대한 이의를 신립하여 같은 해 12.10에 원고가 승소(확정여부는 알 수 없다) 하였다는 것이므로" -/
  f2 : w.injunctionWonOn = some 19591210

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨19621210, hf.f1, not_done_of_unknown (n := 19591210) (fun e he => .injunction _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19621210
    injunctionWonOn := some 19591210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C63Da626
