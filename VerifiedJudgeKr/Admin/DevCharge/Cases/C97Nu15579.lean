import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-10-02 선고 97누15579 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-10-02_97누15579.md` (sha256 `ecc6341aef64d872…`).
문장 대장: `docs/devcharge5/ledger/97누15579.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu15579

namespace I1

/-!
## 쟁점 97누15579-1 — 보정용

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "원심으로서는 원고가 신고한 매입가액에 관하여 심리하여 매매계약서 등에 의하여 매입가액을 인정할 수 있는 경우에는 그 매입가액을 기준으로 부과개시시점지가를 산정하여야 할 것임에도"

**미증명** (court_undetermined): 대법원은 매입가액을 인정할 수 있는지를 심리하라며 원고 패소 부분을 파기환송했고, 실제 매입가액이 얼마인지는 인정하지 않았다(priceShown을 말하는 구절이 없다). 매입가액이 인정되면 그 가액으로 산정해야 한다는 법리만 밝혔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정된 것) 제10조 제3항 단서 중 대통령령이 정하는 경우에만 실제 매입가액을 기준으로 부과개시시점지가를 산정하도록 한 부분" -/
  f1 : w.priceRegime = some .y1993
  /-- [s8] 원문: "1994. 6. 1. 그 중 9,321㎡(이하 이 사건 부과대상 토지라고 한다)에 관하여 주택건설사업계획승인을 받아" -/
  f2 : w.permitDate = some 19940601
  /-- [s8] 원문: "9,321㎡(이하 이 사건 부과대상 토지라고 한다)에 관하여 주택건설사업계획승인을 받아" -/
  f3 : w.permitArea = some 932100
  /-- [s8] 원문: "1996. 4. 30. 사업을 완료하였는데" -/
  f4 : w.projectEnd = some 19960430

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .y1993
    permitDate := some 19940601
    permitArea := some 932100
    projectEnd := some 19960430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu15579
