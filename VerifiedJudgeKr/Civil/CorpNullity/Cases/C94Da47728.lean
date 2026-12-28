import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1995-03-24 선고 94다47728 (가입금반환)

원문: precedent-kr `민사/대법원/대법원_1995-03-24_94다47728.md` (sha256 `b293ef3ef6f98b8b…`).
문장 대장: `docs/corpnull429/ledger/94다47728.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C94Da47728

namespace I1

/-!
## 쟁점 94다47728-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s20] 원문: "위 회원가입계약이 해제됨으로써 당연히 피고에게 복귀하였다 할 것인바"

**미증명** (vocab_gap): 주식을 되찾은 원인이 양도의 합의가 아니라 양도의 원인계약 해제다. transferMade는 양도의 합의만 말하고, 계약 해제로 주식이 당연히 복귀한다는 법리도 규칙에 없다. 주권발행 전 양도의 제한에 걸리지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고 회사가 성립한 때로부터 6월이 경과한 현재에도 그 주권이 발행되어 있지 아니한 이 사건에 있어서" -/
  f1 : w.certIssued = some false
  /-- [s20] 원문: "피고 회사가 성립한 때로부터 6월이 경과한 현재에도 그 주권이 발행되어 있지 아니한 이 사건에 있어서" -/
  f2 : w.sixPassedLater = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.certIssued = some false ∧ Cured w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    sixPassedLater := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C94Da47728
