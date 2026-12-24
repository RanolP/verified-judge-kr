import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-05-31 선고 2014두13706 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-31_2014두13706.md` (sha256 `ebc7926a0f2c7095…`).
문장 대장: `docs/nts14/ledger/2014두13706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2014Du13706

namespace I1

/-!
## 쟁점 2014두13706-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s18] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 다툼은 원고가 실질 1인 주주였는지다. 그 판단을 받으면 직전 최고비율이 100%가 되어 비교가 공허하므로, 판단 하나가 곧 결론이다. 양도담보 반환은 주식 취득이 아니라는 선택적 이유도 성격 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2006. 10. 31." -/
  f3 : w.date = some 20061031

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20061031 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2014Du13706
