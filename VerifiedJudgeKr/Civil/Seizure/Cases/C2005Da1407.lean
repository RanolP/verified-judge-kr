import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2007-04-12 선고 2005다1407 (대여금)

원문: precedent-kr `민사/대법원/대법원_2007-04-12_2005다1407.md` (sha256 `87fc5722c710f686…`).
문장 대장: `docs/seiz246/ledger/2005다1407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2005Da1407

namespace I1

/-!
## 쟁점 2005다1407-1 — 검증용(사후 검증)

법원의 결론: 압류·전부명령은 실체상 효력이 없다
[s16] 원문: "원고의 전부명령은 무효라 하겠고"

이 판결이 스스로 세운 법리로 증명함: absent_at_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "제3채무자에 대한 송달일인 1998. 4. 1." -/
  f1 : w.servedOn = some 19980401
  /-- [s15] 원문: "1998. 4. 1. 당시 피전부채권인 전세금반환채권이 이미 타에 양도되어 존재하지 아니하므로" -/
  f2 : w.claim = some .absent
  /-- [s15] 원문: "이 사건 전부명령은" -/
  f3 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : Ineffective w := by
  exact Or.inr (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980401
    claim := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2005Da1407
