import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1997-11-28 선고 97누9147 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-11-28_97누9147.md` (sha256 `0ff5659622a68f91…`).
문장 대장: `docs/devcharge5/ledger/97누9147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu9147

namespace I1

/-!
## 쟁점 97누9147-1 — 보정용

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s12] 원문: "이 사건 개발사업의 완료시점은 이 조항 제2호 전단 소정의 '개발사업의 목적용도로 사용을 개시'한 아파트 건축공사의 착공시로 보아야 한다고 판단하였는바, 앞에서 본 법리와 관계 법령의 규정에 비추어 보면 원심의 이와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: member_supply_not_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "1993. 6. 11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true
  /-- [s12] 원문: "이 사건 개발사업의 완료시점은 이 조항 제2호 전단 소정의 '개발사업의 목적용도로 사용을 개시'한 아파트 건축공사의 착공시로 보아야 한다고 판단" -/
  f2 : w.assumedEnd = some .buildStart
  /-- [s11] 원문: "주택조합인 원고가 조합원들의 주택을 건설하기 위하여 대지조성사업이 포함된 아파트 건설사업을 시행한" -/
  f3 : w.buyer = some .unionMembers

theorem holding (w : World) (hf : Findings w) : ¬ EndsEarlyBy w .sale := by
  simp [EndsEarlyBy, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    assumedEnd := some .buildStart
    buyer := some .unionMembers }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu9147
