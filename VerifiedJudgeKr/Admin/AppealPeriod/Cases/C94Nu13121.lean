import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-08-25 선고 94누13121 (개별공시지가결정처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1995-08-25_94누13121.md` (sha256 `f92dcdd40f281bf5…`).
문장 대장: `docs/admappeal27/ledger/94누13121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu13121

namespace I1

/-!
## 쟁점 94누13121-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s11] 원문: "이 사건 재조사청구도 적법한 기간 내에 제기된 것임에도 불구하고"

**미증명** (other): 순환: 180일이 지난 데 정당한 사유가 있는가가 다툰 점인데, 처분의 통지를 받지 못한 토지소유자에게 정당한 사유를 인정하는 법리가 규칙에 없어(규칙은 제3자만 다룬다) justCause를 전제로 받아야만 한다. 또 법원이 기간 안이라고 본 것은 훈령에 따른 재조사청구인데, 그것을 심판청구로 볼 사실(서면의 내용)이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 1993.7.21. 개별토지가격결정처분이 있음을 알았다고 보이나" -/
  f1 : w.known = some (.actual 19930721)
  /-- [s11] 원문: "같은 달 23. 재조사청구를 하였음이 분명하므로" -/
  f2 : w.docOn = some 19930723
  /-- [s9] 원문: "피고가 1990.8.30. 지가공시및토지등의평가에관한법률 제10조 제1항 및 개별토지가격합동조사지침(국무총리훈령 제241호, 제248호) 등에 따라 이 사건 대지에 대한 1990.1.1. 기준 개별토지가격을 ㎡당 금 240,000원으로 결정·공고한 사실" -/
  f3 : w.acted = some 19900830

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ k d a, w.known = some (.actual k) ∧ w.docOn = some d ∧ w.acted = some a ∧ Within w 60 k d ∧ ¬ Within w 180 a d := by
  exact ⟨19930721, 19930723, 19900830, hf.f1, hf.f2, hf.f3, within_of w (by decide), not_within_of w (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.actual 19930721)
    docOn := some 19930723
    acted := some 19900830 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C94Nu13121
