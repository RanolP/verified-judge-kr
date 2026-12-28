import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-03-30 선고 2007도523 (부정수표단속법위반·근로기준법위반·유가증권위조·위조유가증권행사·사기·변조유가증권행사·조세범처벌법위반)

원문: precedent-kr `형사/대법원/대법원_2007-03-30_2007도523.md` (sha256 `edc9b279f6d2d6b6…`).
문장 대장: `docs/badcheck2/ledger/2007도523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do523

namespace I1

/-!
## 쟁점 2007도523-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s16] 원문: "제2조 제2항 위반의 범죄사실을 유죄로 인정하였는바, 기록에 비추어 살펴보면, 원심의 증거의 취사선택과 사실인정 및 판단은 정당한 것으로 수긍이 가고"

**미증명** (other): 순환: 미필적 예견과 신뢰의 정당한 이유가 다툰 점인데, 판결문에는 그에 대한 원심의 결론만 있고 근거 사실이 없다. 제시기간과 지급거절 사유를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s15] 원문: "피고인이 이 사건 수표(수표번호 마가10155380호. 액면금액 4억 원)를 발행할 때에" -/
  f2 : w.act = some .delivered
  /-- [s15] 원문: "피고인이 이 사건 수표(수표번호 마가10155380호. 액면금액 4억 원)를 발행할 때에" -/
  f3 : w.role = some .issuer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f3], hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    role := some .issuer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2007Do523
