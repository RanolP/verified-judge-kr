import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2024-05-30 선고 2023다249456 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2024-05-30_2023다249456.md` (sha256 `ecb50bcabc4d52d9…`).
문장 대장: `docs/tort766/ledger/2023다249456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2023Da249456

namespace I2

/-!
## 쟁점 2023다249456-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "그 소멸시효가 완성되어 소멸하였다"

**미증명** (vocab_gap): 시효로 소멸했다고 본 부분은 통지의무 위반이라는 계속적 불법행위로 날마다 발생한 위자료 가운데 '소제기일로부터 역산하여 5년이 되는 날인 2014. 3. 4. 이전에 발생한 부분'과 그 전에 사망한 부모들의 청구권이다(s10, s11). World의 tortOn은 기산일 하나를 받는 술어여서 기간으로 나뉜 손해 묶음을 옮길 수 없고, 판결문에는 특정한 날이 불법행위를 한 날이라는 판단 구절이 없어 LongLapsed의 ∃ t를 채울 수 없다. 또 규칙은 기산일부터 5년 뒤 같은 날의 행사를 기간 안으로 보므로(addYears t 5 < c) 2014. 3. 4. 당일 발생분은 2019. 3. 4. 소 제기로는 Lapsed가 되지 않아 '이전'의 경계에서 법원과 하루 어긋난다. LateAfterRelief w는 장애 해소일(2017. 2. 23.)부터 3년이 지나지 않아 성립하지 않는다(법원은 6개월 경과를 이유로 권리남용 재항변을 배척했다). 장애 해소와 그로부터 6개월이 지난 뒤의 소 제기만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2019. 3. 4. 이 사건 소를 제기하였으므로" -/
  f1 : w.claimDate = some 20190304

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고들이 2017. 2. 23. 전사확인서를 수령함으로써 권리행사의 객관적 장애사유가 해소되었으므로" -/
  a1 : w.barLiftedOn 20170223
  /-- [s13] 원문: "권리행사의 상당한 기간을 연장하여 인정할 특별할 사정이 없음에도" -/
  a2 : ¬ w.specialDelay
  /-- [s11] 원문: "장기소멸시효기간인 5년" -/
  a3 : longYears w = 5
  /-- [s11] 원문: "이 사건 소제기일로부터 역산하여 장기소멸시효기간인 5년이 되는 날인 2014. 3. 4. 이전에 발생한 부분" -/
  a4 : ∀ t, w.tortOn t → t ≤ 20140304

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ReliefOn w 20170223 ∧ addMonths 20170223 6 < 20190304 := by
  exact ⟨Or.inl ha.a1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20190304
    barLiftedOn := fun d => d = 20170223 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base, longYears, PublicMoney]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2023Da249456
