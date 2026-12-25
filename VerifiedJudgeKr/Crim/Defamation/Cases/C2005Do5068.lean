import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2005-10-14 선고 2005도5068 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2005-10-14_2005도5068.md` (sha256 `7450354eefe78b66…`).
문장 대장: `docs/defamation/ledger/2005도5068.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2005Do5068

namespace I1

/-!
## 쟁점 2005도5068-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s14] 원문: "원심판결 이유를 기록 및 위 법리에 비추어 살펴보면, 원심의 위와 같은 사실인정 및 판단은 모두 정당한 것으로 수긍이 가고, 거기에 '비방할 목적'에 관한 법리오해, 채증법칙 위반으로 인한 사실오인 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 공공의 이익 판단에 달려 있고 '특별한 사정 없음'을 따로 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "인터넷 사이트에 그 판시와 같은 내용을 게재" -/
  f1 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "공공의 이익을 위하여 한 것으로 봄이 상당하므로" -/
  a1 : w.publicInterest
  /-- [s14] 원문: "비방의 목적이 있다고 볼 수 없다" -/
  a2 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    publicInterest := True
    slanderPurpose := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2005Do5068
