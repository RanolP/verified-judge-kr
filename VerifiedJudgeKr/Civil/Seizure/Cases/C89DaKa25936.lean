import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1990-04-10 선고 89다카25936 (전부금)

원문: precedent-kr `민사/대법원/대법원_1990-04-10_89다카25936.md` (sha256 `01586d7e6ec1fbeb…`).
문장 대장: `docs/seiz246/ledger/89다카25936.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C89DaKa25936

namespace I1

/-!
## 쟁점 89다카25936-1 — 검증용(사후 검증)

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s8] 원문: "전부명령이 있은 후에 당해 피전부채권을 목적으로 한 세무서장의 국세징수법제41조에 의한 압류는 비록 그것이 임차인의 건물명도전에 행해진 것이었다 해도 효력이 없는 것으로 보아야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고의 이 사건 채권압류 및 전부명령이 1986.10.13. 제3채무자이며 임대인인 피고에게 송달된 사실" -/
  f1 : w.servedOn = some 19861013
  /-- [s7] 원문: "1987.2.5. 위 소외인의 설시 조세채납을 이유로 관할세무서장이 국세징수법에 따라 같은 임차인의 피고에 대한 임대차보증금 반환채권(위에서 본 피전부채권)중 설시 체납조세채권상당금액의 압류와 피고에 대한 통지가 행해졌고 또 같은 해 5.11. 같은 체납자의 별도 체납조세채권 징수를 위하여 같은 목적물 가운데 설시 조세채권 상당금액의 압류와 그 날짜의 피고에 대한 압류통지가 행해졌다는 사실" -/
  f2 : w.rivals = [{ kind := .tax, whole := some false, date := some 19870205 }, { kind := .tax, whole := some false, date := some 19870511 }]
  /-- [s7] 원문: "소외인과 임대인인 피고간의 임대차 관계가 존속중인 1987.2.5." -/
  f3 : w.claim = some .conditional
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.rectified = none
  /-- [s7] 원문: "원고의 이 사건 채권압류 및 전부명령" -/
  f5 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : LaterSeizuresVoid w := by
  have hs : serviceDate w = some 19861013 := by simp [serviceDate, hf.f4, hf.f1]
  refine ⟨hf.f5, Or.inl (Or.inr (Or.inr ⟨_, hf.f1, by decide⟩)), Or.inl ⟨_, hs⟩, Or.inr (Or.inl hf.f3), by simp [hf.f2], ?_⟩
  intro r hr
  simp only [hf.f2, List.mem_cons, List.mem_nil_iff, or_false] at hr
  rcases hr with h | h <;> subst h <;> simp [Rival.arrived, precedes, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19861013
    rivals := [{ kind := .tax, whole := some false, date := some 19870205 }, { kind := .tax, whole := some false, date := some 19870511 }]
    claim := some .conditional }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C89DaKa25936
