import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-12-22 선고 95도1263 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1995-12-22_95도1263.md` (sha256 `29353c2147831a63…`).
문장 대장: `docs/badcheck2/ledger/95도1263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C95Do1263

namespace I1

/-!
## 쟁점 95도1263-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "부정수표단속법 제2조 제2항의 적용대상에 포함된다고 보아야 할 것이다."

**미증명** (court_undetermined): 수표가 제2조 제2항의 적용대상이라고만 판단하고 죄의 성립은 환송심에 맡겼다. 예견에 관한 판단이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s19] 원문: "피고인은 당초 이 사건 당좌수표를 발행함에 있어 발행인란에 적법하게 기명날인을 마쳤고" -/
  f2 : w.role = some .issuer
  /-- [s21] 원문: "피고인에 의하여 수표법상의 요건을 갖춘 유효한 수표로서 발행 교부된 것이고" -/
  f3 : w.act = some .delivered
  /-- [s8] 원문: "위 당좌수표의 발행일자를 1994. 5. 30.로, 액면을 금 180,000,000원으로 재차 정정" -/
  f4 : w.faceDate = some (.on 19940530)
  /-- [s8] 원문: "위 당좌수표는 소지인인 위 조정순이 1994. 6. 2. 은행에 지급제시를 하였던 사실" -/
  f5 : w.presentDate = some 19940602
  /-- [s19] 원문: "무거래를 이유로 지급거절되었음" -/
  f6 : w.refusal = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ PresentedInTime w ∧ RefusedForListedCause w := by
  refine ⟨Or.inl ⟨.issuer, hf.f2, by simp⟩, hf.f3, ?_, Or.inr (Or.inl hf.f6)⟩
  simp [PresentedInTime, hf.f4, hf.f5, dayNum]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    role := some .issuer
    act := some .delivered
    faceDate := some (.on 19940530)
    presentDate := some 19940602
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C95Do1263
