import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-09-25 선고 90누530 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-09-25_90누530.md` (sha256 `28218d4eaa3b904f…`).
문장 대장: `docs/gift45/ledger/90누530.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu530

namespace I1

/-!
## 쟁점 90누530-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심은 심리를 다하지 아니하였거나 채증법칙을 위배하여 사실을 오인한 위법을 범하였다 할 것이고"

**미증명** (court_undetermined): 대법원은 원고 명의 소유권이전등기가 공사금채권의 담보 목적으로 된 것이라고 인정하기 어렵다며 심리미진·채증법칙 위배로 파기환송했을 뿐(s8, s9), 소외 1이 실질소유자이고 원고는 명의만 빌려준 것인지와 증여의제 성립 여부를 스스로 판단하지 않았다. 실제소유자에 관한 원심 판단(담보권 보유)은 파기되어 전제로 쓸 수 없다. 양도담보 등기에 증여의제를 적용하지 않는다는 법리도 규칙에 없다(rules_notes).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "이 사건 토지는 위 소외 1이 금 547,915,000원의 공사비를 들여 매립공사를 한 대가로 받은 것이고" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "이 사건 원고 명의의 소유권이전등기가" -/
  f4 : w.record = .landRegistry
  /-- [s7] 원문: "1987.1.27. 위 가등기에기한본등기를 경료한 사실" -/
  f5 : w.regDate = some 19870127

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1, hf.f2, hf.f5]
  · simp [Target, hf.f3, Lacks, hf.f1, hf.f5]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19870127
    asset := .land
    record := .landRegistry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu530
