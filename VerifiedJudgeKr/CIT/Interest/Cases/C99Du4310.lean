import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2001-10-30 선고 99두4310 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-30_99두4310.md` (sha256 `b8d798f5f261b65a…`).
문장 대장: `docs/cit28/ledger/99두4310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du4310

namespace I1

/-!
## 쟁점 99두4310-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s22] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 임대아파트 실제 부지가 아닌 나머지 토지가 어느 호의 비업무용 부동산인지, 그 용도·취득일·사업연도를 말하는 문장이 판결문에 없다(s14의 사업연도는 건설자금이자 쟁점, s27의 사업연도·취득일은 (주소 5) 토지의 것이다).
-/

end I1

namespace I2

/-!
## 쟁점 99두4310-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s28] 원문: "원고의 비업무용 부동산에 해당하지 아니한다고 본 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: settlement_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "1996. 5. 9. 그 대금을 완납" -/
  f1 : w.settled = some 19960509
  /-- [s27] 원문: "1991년 및 1992년 사업연도" -/
  f2 : w.fiscalYear = some 1992

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.1 ⟨19960509, Or.inr hf.f1, Or.inr ⟨1992, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settled := some 19960509
    fiscalYear := some 1992 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두4310-3 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s32] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): 이 토지의 건축허가 통제일, 취득일, 사업연도를 말하는 문장이 판결문(s31~s33 및 원고 상고 부분)에 없다. 다른 사업연도 기재(s14, s27)는 다른 쟁점·토지의 것이다. 법리만 판시했다.
-/

end I3

end VJK.CIT.Interest.Cases.C99Du4310
