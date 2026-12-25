import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2005-04-29 선고 2003도2137 (명예훼손·출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2005-04-29_2003도2137.md` (sha256 `d0c4e15ee2d23234…`).
문장 대장: `docs/defamation/ledger/2003도2137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do2137

namespace I1

/-!
## 쟁점 2003도2137-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유의 주장과 같은 채증법칙 위배 내지는 명예훼손죄에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (no_facts): 허위·허위 인식 판단만 있다. 공연성에 쓸 인정사실(게시·배포 범위)은 이 부분에 적혀 있지 않고 특정·저하 내용·고의 판단도 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "허위의 사실이지 단순히 세부에 있어" -/
  a1 : w.falsityProven
  /-- [s9] 원문: "허위의 사실이지 단순히 세부에 있어 진실과 약간 차이가 난다거나 다소 과장된 표현을 사용한 것에 불과하다고 볼 수 없다" -/
  a2 : ¬ w.mainPartTrue
  /-- [s9] 원문: "미필적 인식은 있었다고 판단" -/
  a3 : w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := True
    mainPartTrue := False
    knewFalse := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003도2137-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "이 부분 원심판결에는 명예훼손죄의 위법성 조각사유와 출판물에 의한 명예훼손죄에 있어서의 비방의 목적에 관한 법리를 오해하였거나 채증법칙을 위배하여 사실을 오인한 위법이 있다고 하지 않을 수 없고, 이러한 위법은 판결에 영향을 미친 것임이 분명하다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조 조각(중요 부분 진실과 공공의 이익)은 두 판단만으로 닫히고 법원 인정사실이 규칙에서 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "자신들의 홈페이지의 인권란 또는 소식지의 인권소식란에 그 주장 내용을 담은 성명서를 옮겨 담거나 요약하여 게재" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "공공의 이익을 위하여 한 것으로 봄이 상당하고" -/
  a1 : w.publicInterest
  /-- [s18] 원문: "객관적인 진실과 함께 자신들의 요구사항을 적시하고 있을 뿐" -/
  a2 : w.mainPartTrue

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := True
    mainPartTrue := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003도2137-3 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "이 부분 원심판결에는 명예훼손죄의 위법성 조각사유와 출판물에 의한 명예훼손죄에 있어서의 비방의 목적에 관한 법리를 오해하였거나 채증법칙을 위배하여 사실을 오인한 위법이 있다고 하지 않을 수 없고, 이러한 위법은 판결에 영향을 미친 것임이 분명하다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 '공공의 이익'과 '특별한 사정 없음' 판단만으로 닫힌다. 게재 매체가 홈페이지와 소식지 둘이라 수단 사실로 제309조를 배척할 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "인터넷 홈페이지 또는 소식지에 위와 같은 내용을 게재한 행위" -/
  f1 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "공공의 이익을 위하여 한 것으로 봄이 상당하고" -/
  a1 : w.publicInterest
  /-- [s18] 원문: "달리 비방의 목적이 있다고 단정할 수는 없다" -/
  a2 : ¬ w.specialMalice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    publicInterest := True
    specialMalice := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.DefamationLedger.Cases.C2003Do2137
