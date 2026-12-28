import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1993-07-13 선고 93도1341 (특정경제범죄가중처벌등에관한법률위반(사기),부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1993-07-13_93도1341.md` (sha256 `8147c08c41141130…`).
문장 대장: `docs/badcheck2/ledger/93도1341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C93Do1341

namespace I1

/-!
## 쟁점 93도1341-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s18] 원문: "이에 대하여 위 법조항을 적용하여 처단한 것은 정당하고"

**미증명** (no_facts): 제시기간 준수와 결과의 예견을 말하는 인정 구절이 없다. 공모에 의한 주체성과 발행만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s18] 원문: "이 사건 당좌수표들을 발행하여" -/
  f2 : w.act = some .delivered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "다른 공범들과 공모하여 이 사건 당좌수표들을 발행하여" -/
  a1 : w.conspired

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Drawer w ∧ Issued w := by
  exact ⟨Or.inr ha.a1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    conspired := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C93Do1341
