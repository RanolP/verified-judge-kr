import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-12-15 선고 2017도19229 (모욕[피고인이 인터넷 포털사이트 뉴스 댓글 란에 피해자에 대하여 “국민호텔녀”, “퇴물” 등의 표현을 사용하여 모욕하였다고 기소된 사안])

원문: precedent-kr `형사/대법원/대법원_2022-12-15_2017도19229.md` (sha256 `19775afd9d6686c6…`).
문장 대장: `docs/defamation/ledger/2017도19229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do19229

namespace I1

/-!
## 쟁점 2017도19229-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s25] 원문: "그런데도 원심은 그 판시와 같은 이유로 공소사실 중 ‘그냥 국민호텔녀’ 부분까지 전부 무죄로 판단하였는바, 이 부분 원심판단에는 모욕죄의 성립에 관한 법리를 오해하여 충분한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다."

**미증명** (no_facts): 모욕의 고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "영화 개봉 기사에" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "사회적 평가를 저하시킬 만한 모멸적인 표현으로 평가할 수 있고" -/
  a1 : w.insulting
  /-- [s24] 원문: "정당행위로 보기도 어렵다" -/
  a2 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    insulting := True
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017도19229-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s18] 원문: "원심판단 중 ‘그냥 국민호텔녀’를 제외한 나머지 표현들에 대해서는 피해자가 소속된 연예기획사의 홍보방식 및 피해자 출연 영화의 실적 등 피해자의 공적인 영역에 대한 비판으로 다소 거칠게 표현하였더라도 표현의 자유 영역에 해당한다고 평가할 수 있어 원심의 결론을 수긍할 수 있고, 여기에 상고이유 주장과 같은 법리오해의 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 원심은 '모욕적 표현에 해당하지 않거나 사회상규에 위배되지 않는다'고 했고 s18 이 '국민호텔녀'를 뺀 표현에 대해 그 결론을 수긍했다. 이는 `¬ w.insulting ∨ w.socialNormOk` 로 적을 수 있어 술어 공백이 아니다. 판단 전제만으로 닫히므로 증명에 쓰지 않는다.
-/

end I2

end VJK.Crim.DefamationLedger.Cases.C2017Do19229
