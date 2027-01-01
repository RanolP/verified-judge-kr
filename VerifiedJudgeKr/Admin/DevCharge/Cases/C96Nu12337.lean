import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1997-06-27 선고 96누12337 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-06-27_96누12337.md` (sha256 `f21f4c4319cd8171…`).
문장 대장: `docs/devcharge5/ledger/96누12337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C96Nu12337

namespace I1

/-!
## 쟁점 96누12337-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s9] 원문: "원고가 시행한 이 사건 개발사업은 부담금의 부과대상인 개발사업에 해당하는 것이다"

이 판결이 스스로 세운 법리로 증명함: land_forming_kind, permit_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "농가용 창고건립을 위한 부지조성을 목적으로 하는 토지형질변경허가" -/
  f1 : w.kind = some .landForming
  /-- [s8] 원문: "원고가 1994. 5. 16. 도시계획구역 내에 있는" -/
  f2 : w.permitDate = some 19940516
  /-- [s8] 원문: "이 사건 토지(합계 992㎡)에 관하여" -/
  f3 : w.permitArea = some 99200
  /-- [s8] 원문: "도시계획구역 내에 있는" -/
  f4 : w.zone = some .metroUrban ∨ w.zone = some .otherUrban
  /-- [s8] 원문: "토지형질변경허가를 받아" -/
  f5 : w.landPermit = some true
  /-- [s8] 원문: "이 사건 토지의 형상을 창고의 부지로 변경한 후" -/
  f6 : w.landWork = some true

theorem holding (w : World) (hf : Findings w) : Covered w := by
  have hs : SizeMet w := by
    have hb : baseArea w = some 99200 := by simp [baseArea, hf.f1, hf.f3]
    rcases hf.f4 with hz | hz
    · exact ⟨66000, 99200, ⟨19940516, hf.f2, Or.inr ⟨_, hz, by simp [threshold, ordinaryThreshold]⟩⟩, hb, Or.inl (by decide)⟩
    · exact ⟨99000, 99200, ⟨19940516, hf.f2, Or.inr ⟨_, hz, by simp [threshold, ordinaryThreshold]⟩⟩, hb, Or.inl (by decide)⟩
  exact ⟨by simp [KindMet, hf.f1, hf.f5, hf.f6], hs, Or.inr ⟨19940516, hf.f2, by decide⟩, by simp [FinishedBeforeAct, hf.f2], by simp [hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landForming
    permitDate := some 19940516
    permitArea := some 99200
    zone := some .otherUrban
    landPermit := some true
    landWork := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C96Nu12337
