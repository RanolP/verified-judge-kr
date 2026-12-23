import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1985-07-23 선고 85누313 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_85누313.md` (sha256 `e4840bb688ebee6a…`).
문장 대장: `docs/gift45/ledger/85누313.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C85Nu313

namespace I1

/-!
## 쟁점 85누313-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "원인무효인 원고들 명의의 등기만에 의하여 이 사건 부동산의 실질소유자가 원고들에게 이 사건 부동산을 증여한 것으로 볼 수 없다고 판시한 것은 정당하고"

**미증명** (rule_gap): 법원은 원고들 명의의 등기가 농지개혁법에 위배되는 원인무효의 등기라는 이유로 제32조의2를 적용할 수 없다고 했다(s9, s10). 규칙에는 원인무효 등기를 적용에서 빼는 법리가 없고(rules_notes.md '가져오지 않은 것'), World에 등기의 효력을 적는 필드도 없다. 옮길 수 있는 전제(토지, 명의자 앞 등기, 실질소유자 아님)는 오히려 본문 요건 쪽이며 등기일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "이 사건 토지" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "이 사건 토지에 대한 원고들 명의의 등기" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고들은 이 사건 토지의 실질소유자도 아니고" -/
  a1 : w.ownerDiffers

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu313
