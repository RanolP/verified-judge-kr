import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2003-12-26 선고 2003도6036 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2003-12-26_2003도6036.md` (sha256 `86284f977601058c…`).
문장 대장: `docs/defamation/ledger/2003도6036.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do6036

namespace I1

/-!
## 쟁점 2003도6036-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s16] 원문: "그럼에도 불구하고 원심이, 피고인에게 피해자를 "비방할 목적"이 있었음을 전제로 이 사건 공소사실이 형법 제309조 제1항 소정의 출판물에 의한 명예훼손죄에 해당한다고 판단한 것은 상고이유의 주장과 같은 채증법칙에 위반하여 사실을 오인하였거나 형법 제309조 및 제310조의 법리를 오해한 위법을 범하였다고 할 것이다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적·위법성 조각이 이 쟁점의 다툼이다. 수단·제보 사실은 있으나 목적 부인에 필요한 '특별한 사정 없음'을 말하는 구절이 없고, '비방할 목적이 없다'는 조문 요건 이름 그대로의 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "기자인 공소외 4에게 위 정책건의서의 내용에 관하여 7 제보를" -/
  f1 : w.toldTo = some .journalist
  /-- [s13] 원문: "○○도민일보에 이 사건 기사가 게재" -/
  f2 : w.medium = some .newspaper

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "공공의 이익에 관한 것이고" -/
  a1 : w.publicInterest
  /-- [s15] 원문: "적시 사실이 허위가 아닐" -/
  a2 : w.mainPartTrue
  /-- [s15] 원문: ""비방할 목적"도 있었다고 보기 어려우므로" -/
  a3 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toldTo := some .journalist
    medium := some .newspaper
    publicInterest := True
    mainPartTrue := True
    slanderPurpose := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do6036
