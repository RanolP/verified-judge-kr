import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-08-22 선고 99두4006 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-08-22_99두4006.md` (sha256 `59e21a833e29ce5b…`).
원심: 부산고등법원 1999-02-11 선고 98누21, precedent-kr `일반행정/하급심/부산고등법원_1999-02-11_98누21.md` (sha256 `ef5a13790bc7c33b…`).
문장 대장: `docs/cit28/ledger/99두4006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du4006

namespace I1

/-!
## 쟁점 99두4006-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "같은 취지의 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: enumerated_exceptions
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "비업무용 부동산의 요건에 해당하게 된 이 사건 임야" -/
  f1 : w.ground = .forest
  /-- [원심 부산고등법원 1999-02-11 선고 98누21 · a58] 원문: "위 소유권이전등기, 근저당권 및 지상권설정등기 등의 말소를 구하는 소를 제기하여"
  상급심이 수긍함: [s11] "같은 취지의 원심판결은 정당하고" -/
  f2 : w.ownershipSuit = true
  /-- [원심 부산고등법원 1999-02-11 선고 98누21 · a58] 원문: "이 사건 임야에 대하여 위 소유권이전등기, 근저당권 및 지상권설정등기의 말소예고등기를 촉탁하여 그 시경 이 사건 임야에 그 예고등기가 경료된 사실"
  상급심이 수긍함: [s11] "같은 취지의 원심판결은 정당하고" -/
  f3 : w.courtMeasure = some .noticeRegistration

theorem holding (w : World) (hf : Findings w) : ¬ CourtUseBanned w ∧ ¬ JustifiedExcuse w := by
  constructor
  · rintro ⟨_, h⟩
    rw [hf.f3] at h
    cases h
  · rintro ⟨h, _⟩
    rw [hf.f1] at h
    cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .forest
    ownershipSuit := true
    courtMeasure := some .noticeRegistration }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C99Du4006
