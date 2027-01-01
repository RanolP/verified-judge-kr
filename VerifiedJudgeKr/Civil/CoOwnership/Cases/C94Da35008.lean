import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1994-11-11 선고 94다35008 (소유권확인등)

원문: precedent-kr `민사/대법원/대법원_1994-11-11_94다35008.md` (sha256 `790fa81d4c6247a3…`).
문장 대장: `docs/coown265/ledger/94다35008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C94Da35008

namespace I1

/-!
## 쟁점 94다35008-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s10] 원문: "공유물의 보존행위에 속한다고도 할 수 없을 것이므로 다른 공유자의 지분확인 청구는 확인의 이익이 없다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: confirm_interest, others_share_not_preservation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "다른 공유자의 지분확인 청구" -/
  f1 : w.solo = some .assertOthersShare

theorem holding (w : World) (hf : Findings w) : w.affectsOwnRight ≠ some true → NoConfirmInterest w := by
  intro h
  exact ⟨hf.f1, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solo := some .assertOthersShare }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C94Da35008
