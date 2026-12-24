import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2026-04-16 선고 2025두35626 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-16_2025두35626.md` (sha256 `668ed106ac608ef6…`).
문장 대장: `docs/vat6/ledger/2025두35626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2025Du35626

namespace I1

/-!
## 쟁점 2025두35626-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s29] 원문: "이 사건 꽃 장식의 공급이 재화가 아닌 용역의 공급에 해당한다고"

**미증명** (rule_gap): 다툼은 재화 공급인지 용역(예식장업) 공급인지다. 법원 법리는 제반 사정 종합 판단(s21)이고 당사자 의사(소유권 이전보다 이용) 판단을 전제로 받으면 곧 결론이다. 용역 구분 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "생화로 만든 꽃 장식" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2025Du35626
