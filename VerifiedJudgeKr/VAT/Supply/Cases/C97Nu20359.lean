import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-04-27 선고 97누20359 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-04-27_97누20359.md` (sha256 `d5bcf7930c6ff3fc…`).
문장 대장: `docs/vat6/ledger/97누20359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu20359

namespace I1

/-!
## 쟁점 97누20359-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "원심의 위와 같은 인정·판단은 정당하고"

**미증명** (rule_gap): 다툼은 조합·총판이 자기 계산으로 판 것인지 제조업자의 판매를 대리한 것인지다. 위탁·대리매매에서 본인이 공급자라는 조문(법 제6조⑤)은 있으나 대리인지를 사실에서 정하는 규칙이 없고, actor = supplier를 원고에게 주면 그 판단이 전제가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "착화탄을 생산하여" -/
  f1 : w.object = some .movable
  /-- [s10] 원문: "제조업자 10명은 착화탄을 생산하여" -/
  f2 : w.business = some .manufacture

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    business := some .manufacture }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu20359
