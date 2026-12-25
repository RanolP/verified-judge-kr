import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2013-02-28 선고 2010두29192 (소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-28_2010두29192.md` (sha256 `ccc8ca06b89f9836…`).
문장 대장: `docs/vat6/ledger/2010두29192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2010Du29192

namespace I1

/-!
## 쟁점 2010두29192-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s19] 원문: "이와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): 다툼은 부동산매매업의 일환인지(계속성·반복성)다. 법원은 1991~2002년 6회 거래 등으로 판단했고 과세기간별 취득·판매 횟수(시행규칙 제1조①)를 말하지 않는다. '매매업의 일환' 판단을 전제로 받으면 순환이다. 임대 건물의 양도라는 사실만으로도 Supplied는 증명되지만 다툼(매매업)과 사업양도 주장을 건드리지 않아 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토지 340㎡를 매수하여 그 지상에 상가건물" -/
  f1 : w.object = some .building
  /-- [s13] 원문: "부동산임대업의 사업자등록을 하고 제1부동산을 임대하던 중" -/
  f2 : w.business = some .rental
  /-- [s13] 원문: "2001. 3. 15. 이를 양도하였다" -/
  f3 : w.cause = some .transfer
  /-- [s13] 원문: "2001. 3. 15. 이를 양도하였다" -/
  f4 : w.actor = some .supplier
  /-- [s13] 원문: "2001. 3. 15. 이를 양도하였다" -/
  f5 : w.date = 20010315

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    cause := some .transfer
    actor := some .supplier
    date := 20010315 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두29192-2 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s22] 원문: "사업의 양도에 해당하지 아니한다고 판단한 것은 정당하고"

**미증명** (rule_gap): 사업양도가 아니라는 법리(s21)는 '부동산매매업자의 사업활동의 일환'을 요건으로 한다. 이를 횟수 기준에서 끌어낼 과세기간별 횟수가 없고, 그 판단을 전제로 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "토지 340㎡를 매수하여 그 지상에 상가건물" -/
  f1 : w.object = some .building
  /-- [s13] 원문: "2001. 3. 15. 이를 양도하였다" -/
  f2 : w.cause = some .transfer
  /-- [s13] 원문: "2001. 3. 15. 이를 양도하였다" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .transfer
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C2010Du29192
