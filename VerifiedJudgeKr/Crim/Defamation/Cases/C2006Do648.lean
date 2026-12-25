import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-08-25 선고 2006도648 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손)·출판물에의한명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2006-08-25_2006도648.md` (sha256 `90ab1195ee127e19…`).
문장 대장: `docs/defamation/ledger/2006도648.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do648

namespace I1

/-!
## 쟁점 2006도648-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s20] 원문: "원심판결의 이유를 기록과 위 법리에 비추어 살펴보면, 원심의 위와 같은 사실인정 및 판단은 모두 정당한 것으로 수긍이 가고, 거기에 채증법칙 위배로 인한 사실오인이나 명예훼손죄에 있어서의 사실의 적시나 비방 목적에 관한 법리오해 등의 위법이 없다."

**미증명** (no_facts): 저하 내용·특정·고의·허위·허위 인식과 공공의 이익이 아니라는 판단을 말하는 구절이 없고 게시 매체별 사실이 나뉘어 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "홈페이지나 유인물 등에 게재한 게시물" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "구체적 사실의 적시에 해당" -/
  a1 : w.factStated
  /-- [s20] 원문: "비방할 목적도 인정" -/
  a2 : w.slanderPurpose
  /-- [s26] 원문: "정당한 이유가 있다고 보기도 어렵다" -/
  a3 : ¬ w.beliefReason

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    factStated := True
    slanderPurpose := True
    beliefReason := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도648-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s43] 원문: "위 법리 및 기록에 비추어 살펴보면, 원심의 위와 같은 사실인정 및 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유로 주장하는 바와 같은 채증법칙 위배로 인한 사실오인이나 명예훼손죄에 있어서의 비방 목적에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 주위적(허위 아님)·예비적(비방 목적 없음) 판단만으로 닫힌다. 기사 매체와 배포 범위의 인정사실이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "묵시적으로 그 전제가 되는 사실을 적시한 것으로 보기는 어렵다" -/
  a1 : ¬ w.factStated
  /-- [s43] 원문: "기사의 내용이 객관적 사실에 부합할 뿐만 아니라" -/
  a2 : w.mainPartTrue
  /-- [s43] 원문: "비방할 목적이 있었다고 보기는 어렵다" -/
  a3 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False
    mainPartTrue := True
    slanderPurpose := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2006Do648
