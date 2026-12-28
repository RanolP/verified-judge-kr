import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1977-06-28 선고 77다76 (전부금)

원문: precedent-kr `민사/대법원/대법원_1977-06-28_77다76.md` (sha256 `42c7e91fb1852c62…`).
문장 대장: `docs/seiz246/ledger/77다76.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C77Da76

namespace I1

/-!
## 쟁점 77다76-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s10] 원문: "소외 도인수의 신청에 의한 채권전부명령은 유효하고"

**미증명** (no_facts): 전부명령이 채무자(삼양개발 주식회사)에게 송달되었다는 인정사실 구절이 없다. 구법의 Settled는 채무자 송달도 요구한다. 이 판결은 제3채무자에게 송달되어 효력이 생긴다고만 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 명령이 발부된 1973.5.10" -/
  f1 : w.ordered = some 19730510
  /-- [s10] 원문: "동 전부명령이 제3채무자인 피고에게 송달된 1973.5.13" -/
  f2 : w.servedOn = some 19730513
  /-- [s10] 원문: "1973.5.13전인 같은달 12에 공사도급 계약이 체결되어 47,320,000원의 공사보수금 채권이 발생한 사실" -/
  f3 : w.claim = some .present
  /-- [s10] 원문: "47,320,000원의 공사보수금 채권이 발생한 사실" -/
  f4 : w.claimAmount = some 47320000
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none
  /-- [s10] 원문: "채권전부명령은 유효하고" -/
  f6 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ OldProcedure w ∧ ServedThird w ∧ ClaimFit w := by
  exact ⟨hf.f6, Or.inl (Or.inr (Or.inl ⟨_, hf.f1, by decide⟩)), Or.inl ⟨19730513, by simp [serviceDate, hf.f5, hf.f2]⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19730510
    servedOn := some 19730513
    claim := some .present
    claimAmount := some 47320000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C77Da76
