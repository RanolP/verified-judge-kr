import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-07-28 선고 91누12844 (시외버스운송사업계획변경인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-07-28_91누12844.md` (sha256 `28c5a8b8a6319351…`).
문장 대장: `docs/admappeal27/ledger/91누12844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C91Nu12844

namespace I1

/-!
## 쟁점 91누12844-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "정당한 사유가 있는 경우에 해당하는지의 여부를 가려보았어야 할 것이다"

**미증명** (court_undetermined): 법원은 정당한 사유가 있는지를 정하지 않고 심리 미진 등으로 파기환송했다. 더 심리할 것: 원고가 심판청구기간 안에 처분이 있은 것을 알았거나 쉽게 알 수 있었다고 볼 특별한 사정(s38).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 처분이 있은지 260여일이 지난 뒤인 1989.12.7.에야 행정심판을 청구하였으므로" -/
  f1 : w.filed = some 19891207
  /-- [s8] 원문: "피고가 1989.3.13. 소외 전북여객자동차주식회사에 대하여 시외버스운송사업계획의 변경을 인가하는 이 사건 처분을 하기에 앞서" -/
  f2 : w.acted = some 19890313
  /-- [s38] 원문: "이 사건 처분의 상대방이 아닌 원고가" -/
  f3 : w.thirdParty = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.filed = some f ∧ PastActed w f ∧ (¬ w.couldFile → ActedOk w f) := by
  exact ⟨19891207, hf.f1, ⟨19890313, hf.f2, Or.inl ⟨hf.f4, not_within_of w (by decide)⟩⟩, fun h => Or.inr (Or.inr ⟨hf.f3, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19891207
    acted := some 19890313
    thirdParty := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C91Nu12844
