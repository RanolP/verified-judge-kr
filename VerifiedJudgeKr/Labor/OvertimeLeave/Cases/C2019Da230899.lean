import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2019-10-18 선고 2019다230899 (임금)

원문: precedent-kr `민사/대법원/대법원_2019-10-18_2019다230899.md` (sha256 `45b691b14b2c2211…`).
문장 대장: `docs/overt56/ledger/2019다230899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2019Da230899

namespace I1

/-!
## 쟁점 2019다230899-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s9] 원문: "기말수당, 정근수당, 체력단련비는 통상임금에 포함되는 반면"

**미증명** (no_facts): 각 수당의 지급 시기·대상·조건을 말하는 구절이 없고 결론만 있다.
-/

end I1

namespace I2

/-!
## 쟁점 2019다230899-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s9] 원문: "명절 휴가비는 통상임금에 포함되지 않는다고 판단하였다"

**미증명** (no_facts): 명절 휴가비의 지급 조건을 말하는 구절이 없고 결론만 있다. 이 임금에 관한 부분이 파기환송되어 병행사건이 아니었는지 알 수 없으므로 종래 법리가 적용된다고 하지 않고, 근로가 2024. 12. 18.까지 제공되었다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s3] 원문: "서울고법 2019. 4. 5. 선고" -/
  f8 : w.lowerRuling = some 20190405

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : WorkedBefore w := by
  exact Or.inr ⟨_, hf.f8, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lowerRuling := some 20190405 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019다230899-3 — 검증용(사후 검증)

법원의 결론: 야간근로 가산임금을 지급해야 한다
[s12] 원문: "야간근로수당을 지급할 의무가 있다고 판단하였다"

**미증명** (no_facts): 오후 10시부터 오전 6시 사이에 근로했다는 사실을 말하는 구절이 없다. 야간근로가 인정되는지가 다툼이어서 결론 구절에서 만들면 순환이다.
-/

end I3

namespace I4

/-!
## 쟁점 2019다230899-4 — 검증용(사후 검증)

법원의 결론: 월의 통상임금 산정 기준시간 수를 정했다
[s21] 원문: "그 총근로시간 수에 포함되는 토요일의 유급으로 처리되는 시간은 취업규칙에서 정한 4시간이라고 보아야 한다"

**미증명** (other): 순환: 다툼은 토요일의 유급 처리 시간이 4시간인지 8시간인지 하나다(원심 243시간 s22, 대법원 4시간 s21). 1주 52시간을 받으면 그 답이 전제에 들어가고 남는 것은 산수뿐이다. 근로계약에 명시가 없으면 취업규칙이 정한 유급 시간을 따른다는 단계(s16, s18, s21)가 규칙에 없다. 2020다247190-4와 같게 처리했다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C2019Da230899
