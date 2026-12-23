import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1986-09-09 선고 85누934 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누934.md` (sha256 `0cfb6b228620168f…`).
문장 대장: `docs/gift45/ledger/85누934.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C85Nu934

namespace I1

/-!
## 쟁점 85누934-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s15] 원문: "증여의제규정이 적용될 여지가 없다"

**미증명** (rule_gap): 법원은 채권 담보 목적으로 채무자 소유 건물의 소유명의가 채권자대표인 원고 앞으로 이전된 것이면 채권자들은 소유권(지분권)이 아니라 담보권을 가질 뿐이어서 제32조의2가 적용될 여지가 없다고 했다(s13~s15). 규칙에는 양도담보를 적용에서 빼는 법리가 없다(rules_notes.md '가져오지 않은 것'). 법원은 다른 채권자들이 실질소유자가 아니라고 했을 뿐 실제소유자가 명의자인 원고와 같다고 하지는 않았으므로(원심은 원고도 실질소유자가 아니라고 했다, s10~s11) ¬ w.ownerDiffers로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "이 사건 건물의 2분의 1지분" -/
  f3 : w.asset = .building
  /-- [s9] 원문: "1983.5.6 그 명의로 소유권이전의 본등기를 마쳤는 바" -/
  f4 : w.record = .landRegistry
  /-- [s9] 원문: "1983.5.6 그 명의로 소유권이전의 본등기를 마쳤는 바" -/
  f5 : w.regDate = some 19830506

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19830506
    asset := .building
    record := .landRegistry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu934
