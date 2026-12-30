import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2013-12-26 선고 2011도7185 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2013-12-26_2011도7185.md` (sha256 `2811f2ff88a27efc…`).
문장 대장: `docs/badcheck2/ledger/2011도7185.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2011Do7185

namespace I1

/-!
## 쟁점 2011도7185-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "필요한 심리를 다하지 아니한 잘못이 있다"

**미증명** (court_undetermined): 대법원은 유통 가능성이 배제된 증거증권이어서 처벌할 수 없다고 "볼 여지가 충분하다"고만 하고, 그 특별한 사정과 정당한 보충권의 범위를 심리하라며 파기환송했다. 유통증권성이 없는 백지수표에 관한 s10의 법리는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표 단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s12] 원문: "공소외 회사의 대표이사인 피고인은" -/
  f2 : w.role = some .corpSigner
  /-- [s12] 원문: "이 사건 백지수표 1장을 작성하여 교부한 사실" -/
  f3 : w.act = some .delivered
  /-- [s12] 원문: "거래정지처분으로 수표금을 지급받지 못한 사실" -/
  f4 : w.refusal = some .suspended
  /-- [s12] 원문: "2010. 4. 2. 전북은행에 지급제시하였으나" -/
  f5 : w.presentDate = some 20100402
  /-- [s12] 원문: "액면금액 및 발행일이 백지인 이 사건 백지수표" -/
  f6 : w.amountBlank = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ RefusedForListedCause w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3, Or.inr (Or.inl hf.f4)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpSigner
    act := some .delivered
    refusal := some .suspended
    presentDate := some 20100402
    amountBlank := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2011Do7185
