import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2026-04-16 선고 2025두35626 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-16_2025두35626.md` (sha256 `668ed106ac608ef6…`).
문장 대장: `docs/vat26/ledger/2025두35626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2025Du35626

namespace I1

/-!
## 쟁점 2025두35626-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s29] 원문: "용역의 공급에 해당한다고 보아"

**미증명** (rule_gap): 재화(화초 소매)와 용역(예식장업 유사)의 구분은 법리상 여러 사정을 종합해 판단하며, 그 구분 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "생화로 만든 꽃 장식(이하 ‘이 사건 꽃 장식’이라 한다)을 예식장에 설치하는 방법으로" -/
  f1 : w.activity = .flowerDecoration

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .flowerDecoration }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두35626-2 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s36] 원문: "원심의 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): '거래 관행상 통상 부수'(법 제14조 제1항 제2호)가 곧 다툼이고, 계약 편입·일괄 결제 같은 사실에서 끌어내는 일반 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "별개의 ‘주식회사 ○○○ △△△’ 명의 사업장" -/
  f1 : w.activity = .flowerDecoration
  /-- [s9] 원문: "원고 명의의 사업장(이하 ‘본점 사업장’이라 한다)을 통해 예식을 진행하고자 하는" -/
  f2 : w.suppliesMain = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .flowerDecoration
    suppliesMain := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2025Du35626
