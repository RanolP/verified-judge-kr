import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-10-13 선고 2005도3112 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2006-10-13_2005도3112.md` (sha256 `aec16fd8d67a6781…`).
문장 대장: `docs/defamation/ledger/2005도3112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2005Do3112

namespace I1

/-!
## 쟁점 2005도3112-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s24] 원문: "결국, 피고인에게 고소인을 비방할 목적이 인정된다고 판단한 원심은 비방할 목적의 의미에 관한 법리오해 또는 채증법칙 위반의 잘못이 있어 그대로 유지될 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 '공공의 이익'·'특별한 사정 없음' 판단만으로 닫힌다. 인터넷신문 게시라는 사실은 목적 규칙에서 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "고소인의 욕설 및 폭언에 관하여 사실 그대로 소개하고" -/
  f1 : w.reach = some .public
  /-- [s19] 원문: "인터넷신문인" -/
  f2 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "공공의 이익에 관한 것으로 보아야 할 것" -/
  a1 : w.publicInterest
  /-- [s21] 원문: "고소인을 비방할 만한 동기도 찾아볼 수 없다" -/
  a2 : ¬ w.specialMalice
  /-- [s22] 원문: "고소인을 비방할 목적이 있었다고 인정하기는 어렵다" -/
  a3 : ¬ w.slanderPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    medium := some .internet
    publicInterest := True
    specialMalice := False
    slanderPurpose := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2005Do3112
