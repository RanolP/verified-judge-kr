import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1994-10-14 선고 94누3889 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-14_94누3889.md` (sha256 `d4f73691b282d268…`).
문장 대장: `docs/cit28/ledger/94누3889.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C94Nu3889

namespace I1

/-!
## 쟁점 94누3889-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s9] 원문: "이 사건 과세처분을 위법하다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: settlement_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1990.7.11.(원심판결 이유 중 1991.4.11.이라고 한 부분은 오기로 보인다) 매도인에게 최종잔금을 미리 지급하고" -/
  f1 : w.settled = some 19900711
  /-- [s9] 원문: "이 사건 과세연도인 1989년" -/
  f2 : w.fiscalEnd = some 19891231
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.specialAcquisition = none

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.1 ⟨19900711, Or.inr ⟨hf.f1, hf.f3⟩, Or.inl ⟨19891231, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settled := some 19900711
    fiscalEnd := some 19891231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C94Nu3889
