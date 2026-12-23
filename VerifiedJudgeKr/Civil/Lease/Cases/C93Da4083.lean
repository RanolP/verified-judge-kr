import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1993-11-23 선고 93다4083 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_1993-11-23_93다4083.md` (sha256 `6384f9fb29584b2b…`).
문장 대장: `docs/lease3/ledger/93다4083.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C93Da4083

namespace I1

/-!
## 쟁점 93다4083-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "피고는 채권담보를 위하여 이 사건 주택에 관하여 소유권이전등기를 경료한 양도담보권자에 불과하여 임차주택의 양수인에 해당한다고 할 수 없고, 따라서 피고가 임차주택의 양수인임을 전제로 한 원고의 이사건 임차보증금반환청구는 받아들일 수 없는 것이라 할 것이다"

**미증명** (rule_gap): 법원이 판단한 것은 법 제3조 제2항(양수인의 임대인 지위 승계)의 '양수인'에 양도담보권자가 드는지다. 규칙은 제3조 제1항의 대항력(Opposable)만 담고 임대인 지위 승계와 양수인의 범위를 담지 않는다. 상대방 어휘(Rival)에도 양도담보권자가 없다. 인도일·전입신고일·소유권이전등기일도 판결문에 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 위 소외인으로부터 그 중 1층부분을 임차하여 입주하고 전입신고까지 한 상태에서" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이사건 주택은 원래 소외인의 소유로서 원고가 위 소외인으로부터 그 중 1층부분을 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "이사건 주택은 원래 소외인의 소유로서 원고가 위 소외인으로부터 그 중 1층부분을 임차하여" -/
  f3 : w.lessor = .owner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C93Da4083
