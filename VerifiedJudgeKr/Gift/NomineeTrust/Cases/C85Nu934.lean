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

이 판결이 스스로 세운 법리로 증명함: security_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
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
  /-- [s9] 원문: "그 채권보전을 위하여 1982.7.1 위 소외회사 소유인 부산 동래구 수안동 325의 4 소재 이 사건 건물의 2분의 1지분에 관하여 원고가 위 채권자대표로 선출되어 그 명의로" -/
  f6 : w.securityTransfer = true

theorem holding (w : World) (hf : Findings w) : SecurityOnly w := by
  exact ⟨Or.inr hf.f3, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19830506
    asset := .building
    record := .landRegistry
    securityTransfer := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu934
