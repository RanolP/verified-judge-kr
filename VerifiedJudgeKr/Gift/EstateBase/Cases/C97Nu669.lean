import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1997-11-14 선고 97누669 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-14_97누669.md` (sha256 `0f9377df7f673f8a…`).
문장 대장: `docs/inh13/ledger/97누669.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C97Nu669

namespace I2

/-!
## 쟁점 97누669-2 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s14] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 비석·상석 설치비용을 지출했다는 인정사실 구절(owed)이 없다(s8은 원심의 사실인정이 정당하다고만 한다). 그 비용이 합리적인 범위 안이라는 판단(funeralInScope)도 s13의 일반 법리와 s14의 '같은 취지의 원심 판단은 정당'뿐이어서 이 사건 비용에 관한 구절로 집을 수 없다. 거주자 여부도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제4조 제1항 제2호" -/
  f1 : w.lawBefore = some 4662

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C97Nu669
