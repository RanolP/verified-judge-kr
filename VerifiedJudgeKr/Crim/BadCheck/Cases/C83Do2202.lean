import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-10-25 선고 83도2202 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-10-25_83도2202.md` (sha256 `08113145353d95e9…`).
문장 대장: `docs/badcheck2/ledger/83도2202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C83Do2202

namespace I1

/-!
## 쟁점 83도2202-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s8] 원문: "그 수표금액을 입금하여 변제하였다 하더라도 부정수표발행인의 형사책임을 면할 수 없고"

**미증명** (no_facts): 부도의 예견과 제시기간 안의 제시를 법원이 인정한 구절이 없다. 부도 뒤의 변제는 규칙의 성립 요건에 들어 있지 않아 결론과 어긋나지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조" -/
  f1 : w.charge = .illegal ∨ w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s8] 원문: "피고인이 발행한 이 사건 수표" -/
  f2 : w.role = some .issuer
  /-- [s8] 원문: "피고인이 발행한 이 사건 수표" -/
  f3 : w.act = some .delivered
  /-- [s8] 원문: "예금부족으로 제시기일에 지급되지 아니한" -/
  f4 : w.refusal = some .shortFunds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ RefusedForListedCause w := by
  exact ⟨Or.inl ⟨.issuer, hf.f2, by decide⟩, hf.f3, Or.inl hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C83Do2202
