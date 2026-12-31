import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1996-09-24 선고 95누15438 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-24_95누15438.md` (sha256 `6ac0d6fa1b40154c…`).
문장 대장: `docs/cit93/ledger/95누15438.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C95Nu15438

namespace I1

/-!
## 쟁점 95누15438-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "원심판결은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 지급액이 "국내에 있는 자산과 관련하여" 받은 것인지가 쟁점인데, 판결은 "할 수 없음이 분명"하다고만 하고 관련 자산이 무엇인지 정하는 법리를 적지 않았다. 손해배상청구권이 국내 자산이 아니라는 일반 법리는 뒤의 97누966에서 적혔다. 그 법리를 쓰려면 관련 자산이 손해배상청구권뿐이라는 사실이 있어야 하는데, "손해배상 청구소송을 제기하여"(s8)는 다른 국내 자산과 관련이 없다는 것까지 말하지 않는다(2027-01 검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "손해배상금 합계" -/
  f1 : w.asserted = .assetDamages

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .assetDamages }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C95Nu15438
