import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-10-11 선고 83도2088 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-10-11_83도2088.md` (sha256 `3e3f00d52803d338…`).
문장 대장: `docs/badcheck2/ledger/83도2088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C83Do2088

namespace I1

/-!
## 쟁점 83도2088-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s9] 원문: "피고인에게 부정수표단속법위반의 고의가 없었다고 할 수 없으므로"

**미증명** (no_facts): 순환: 고의가 쟁점이고, 고의가 있다는 말은 법원의 결론뿐이다. 은행의 거절 사유는 차월약정의 조건 불이행과 거래 단절로 적혀 있어 예금부족·거래정지처분·해지 가운데 하나로 옮길 수 없고, 제시기간의 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조" -/
  f1 : w.charge = .illegal ∨ w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s9] 원문: "피고인 발행의 이 사건 수표" -/
  f2 : w.role = some .issuer
  /-- [s9] 원문: "피고인 발행의 이 사건 수표" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C83Do2088
