import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-01-26 선고 2004도1632 (특정범죄가중처벌등에관한법률위반(뇌물)·특정경제범죄가중처벌등에관한법률위반(배임)·축산업협동조합법위반·출판물에의한명예훼손·업무방해·국회회의장소동)

원문: precedent-kr `형사/대법원/대법원_2007-01-26_2004도1632.md` (sha256 `9cbe4dcbeaad8d8d…`).
문장 대장: `docs/defamation/ledger/2004도1632.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do1632

namespace I1

/-!
## 쟁점 2004도1632-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s29] 원문: "따라서 위 각 광고에 다소 과장되거나 비방적인 표현이 들어 있기는 하지만 기재된 사실 전체의 내용은 진실한 것이어서 허위사실 적시로 인한 출판물 명예훼손죄가 성립하지 아니한다고 본 원심의 판단은 정당하다고 수긍되고, 거기에 검사가 상고이유에서 주장하는 바와 같은 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 아님은 '기재 사실 전체가 진실'이라는 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "기재된 사실 전체의 내용은 진실한 것" -/
  a1 : w.mainPartTrue

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도1632-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s42] 원문: "그럼에도 불구하고, 원심이 위 각 광고의 동기, 표현의 부적절함과 방법, 그로 인한 농림부장관의 명예훼손의 점을 들어 비방의 목적에 기한 광고라고 단정한 조치는 형법 제309조 제1항의 ‘비방의 목적’ 혹은 형법 제310조의 ‘공공의 이익’에 관한 법리를 오해하여 판결 결과에 영향을 미친 잘못이 있다 할 것이고, 이 점을 지적하는 취지의 피고인의 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 공공의 이익 판단에 달려 있고 '특별한 사정 없음'을 따로 말하는 구절이 없다. 게재 매체(일간지) 사실은 목적 규칙에서 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "조선일보 등 4개 일간지에" -/
  f1 : w.medium = some .newspaper

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "공적 관심사안을 대상으로 한 것으로 볼 수 있고" -/
  a1 : w.publicInterest
  /-- [s41] 원문: "정책 혹은 그 방법론에 대한 비판을 주된 동기 내지 목적으로 하였다고 볼 여지가 더 많고" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .newspaper
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do1632
