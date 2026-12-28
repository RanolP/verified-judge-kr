import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1988-09-27 선고 88누29 (하천공작물(보)설치공사준공검사증발급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1988-09-27_88누29.md` (sha256 `ffdd4ee81ce536f0…`).
문장 대장: `docs/admappeal27/ledger/88누29.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C88Nu29

namespace I1

/-!
## 쟁점 88누29-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "위와 같은 정당한 사유가 있는지 여부를 가려 이 사건 소의 적법여부를 판단하였어야 함에도 불구하고"

**미증명** (court_undetermined): 제3자에게는 특별한 사정이 없는 한 정당한 사유가 있다는 법리를 말하고, 원심이 정당한 사유의 유무를 가렸어야 한다며 파기환송했다. 정당한 사유가 있는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 1985.12.24.자로 피고보조참가인에게 하천공작물보설치공사준공인가처분을 하였던바" -/
  f1 : w.acted = some 19851224
  /-- [s8] 원문: "피고보조참가인에게 하천공작물보설치공사준공인가처분을 하였던바, 원고는" -/
  f2 : w.thirdParty = some true
  /-- [s8] 원문: "원고는 1986.8.22.에 이 사건 처분이 있음을 알고" -/
  f3 : w.known = some (.actual 19860822)
  /-- [s8] 원문: "같은 해 9.13.에 그 심판청구를 하여" -/
  f4 : w.filed = some 19860913
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.special = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, w.filed = some f ∧ PastActed w f ∧ ∃ k n, NotBefore w k ∧ BaseDays w k f n ∧ Within w n k f := by
  have _ := hf.f2
  exact ⟨19860913, hf.f4, ⟨19851224, hf.f1, Or.inl ⟨hf.f6, not_within_of w (by decide)⟩⟩, 19860822, 60, by simp [NotBefore, hf.f3],
    baseDays_60 w hf.f5 (by decide) (by decide), within_of w (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19851224
    thirdParty := some true
    known := some (.actual 19860822)
    filed := some 19860913 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C88Nu29
