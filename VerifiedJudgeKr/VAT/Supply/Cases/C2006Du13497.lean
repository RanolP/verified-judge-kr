import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-12-24 선고 2006두13497 (부가가치세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두13497.md` (sha256 `9f300821edfb3e22…`).
문장 대장: `docs/vat6/ledger/2006두13497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du13497

namespace I1

/-!
## 쟁점 2006두13497-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "이 사건 신용카드매출액을 부가가치세의 과세표준에 포함시킬 수 없다고 판단하였는바"

**미증명** (rule_gap): 다툼은 재화 공급을 가장한 투자금 수수인지다. 법원 법리는 가격의 합리성·사용 의도·투자금 회수 예정 등을 종합 판단한다(s8). '투자금 유치가 실질'이라는 판단을 전제로 받으면 순환이고, 종합 판단을 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "물수건제조기의 구입가격은 210,000원 가량에 불과" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2006Du13497
