import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-04-09 선고 2004도340 (출판물에의한명예훼손(일부인정된죄명:명예훼손)·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2004-04-09_2004도340.md` (sha256 `077901f5ce40f73e…`).
문장 대장: `docs/defamation/ledger/2004도340.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do340

namespace I1

/-!
## 쟁점 2004도340-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "기록에 비추어 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당하여 수긍할 수 있고, 거기에 채증법칙위배로 인한 사실오인이나 형법 제307조 제2항에 정하여진 공연성의 해석적용에 관한 법령위반의 위법이 없다."

**미증명** (no_facts): 피해자 특정·사실 적시·저하 내용·허위의 증명·허위 인식을 말하는 구절이 이 쟁점 부분에 없다(전파가능성과 그 용인만 판단했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "서울시 정무부시장 공소외 3에게 그 판시와 같은 허위 사실들을 적시" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "불특정 또는 다수인에게 전파될 가능성이 있었음을 인식하면서" -/
  a1 : w.spreadLikely
  /-- [s9] 원문: "전파될 가능성이 있었음을 인식하면서 이를 용인하고 있었음이 인정" -/
  a2 : w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := True
    intent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도340-2 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s14] 원문: "원심의 위와 같은 사실인정과 판단은 정당하여 수긍할 수 있고, 거기에 상고이유로 주장하는 바와 같은 채증법칙위배로 인한 사실오인이나 형법 제309조 제2항의 해석적용에 관한 법령위반의 위법이 없다."

**미증명** (no_facts): 출판물 이용 수단·배포 범위의 인정사실과 특정·사실 적시·저하 내용 판단이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "제보한 내용이 모두 허위 사실" -/
  a1 : w.falsityProven
  /-- [s13] 원문: "허위의 인식이 있었으며" -/
  a2 : w.knewFalse
  /-- [s13] 원문: "비방할 목적도 인정된다" -/
  a3 : w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := True
    knewFalse := True
    slanderPurpose := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do340
