import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2013-09-13 선고 2011다69190 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2013-09-13_2011다69190.md` (sha256 `7955475514db9e17…`).
문장 대장: `docs/coown265/ledger/2011다69190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2011Da69190

namespace I1

/-!
## 쟁점 2011다69190-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s14] 원문: "원심이 이 사건 건물에 대한 공유물분할을 경매에 의하여야 한다고 판단한 것은 부동산 경매의 대상에 관한 법리를 오해하여 판단을 그르친 것이다"

**미증명** (rule_gap): 건축허가나 신고 없이 지은 미등기 건물은 경매로 분할할 수 없다는 법리(s13)가 규칙에 없고, 무허가·미등기라는 사실을 담을 필드도 없다. MethodUnlawful의 경매 사유는 현물분할이 곤란하지도 않고 가액이 현저히 줄 염려도 없는 경우뿐인데 이 판결은 그런 판단을 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 건물을 경매에 부쳐 그 대금에서 경매비용을 공제한 나머지 금액을 공유자들인 원고와 피고들에게 그 지분 비율에 따라 각 1/7씩 분배함이 상당하다고 판단하였다" -/
  f1 : w.method = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2011Da69190
