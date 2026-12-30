import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2005-05-13 선고 2004두2073 (개발부담금부과처분취소)

원문: precedent-kr `민사/대법원/대법원_2005-05-13_2004두2073.md` (sha256 `5a492928a8b1804c…`).
문장 대장: `docs/devcharge5/ledger/2004두2073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2004Du2073

namespace I1

/-!
## 쟁점 2004두2073-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s21] 원문: "이 사건 개발사업의 사업대상토지의 면적은 개발부담금의 부과대상이 된다고 할 것이다"

**미증명** (rule_gap): 규칙은 지목변경 사업의 규모를 지목이 바뀐 토지의 면적(changedArea)으로 재지만, 이 판결은 지목변경 사업에서도 인가 등을 받은 사업대상토지의 면적(1,058㎡)을 기준으로 했다. 지목이 바뀐 면적이 1,058㎡라는 것은 다툰 결론 구절(74㎡ 부분도 건축으로 지목이 바뀌었으므로 전체가 대상토지)에서만 나오므로 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "'지목변경이 수반되는 개발사업'에 해당하고" -/
  f1 : w.kind = some .landCategory
  /-- [s10] 원문: "분당구청장은 2000. 12. 30. 원고에게 대지면적을 984㎡로 하여 건축허가를 하였고" -/
  f2 : w.permitDate = some 20001230
  /-- [s10] 원문: "위 건축허가에 기하여 신축한 건물에 대하여 건축물 사용승인을 한 사실" -/
  f3 : w.built = some true
  /-- [s21] 원문: "위 1,058㎡ 전체에 대한 토지형질변경허가 및 농지전용협의를 포함하는 의미에서 이 사건 건축허가를 하게 되었으며" -/
  f4 : w.permitArea = some 105800
  /-- [s21] 원문: "위 1,058㎡ 전체에 대한 토지형질변경허가 및 농지전용협의를 포함하는 의미에서 이 사건 건축허가를 하게 되었으며" -/
  f5 : w.landPermit = some true
  /-- [s13] 원문: "개발부담금 부과대상 기준인 990㎡" -/
  f6 : w.zone = some .otherUrban

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ t a, MinArea w t ∧ w.permitArea = some a ∧ t ≤ a := by
  exact ⟨99000, 105800, ⟨20001230, hf.f2, Or.inr ⟨.otherUrban, hf.f6, by simp [threshold, ordinaryThreshold]⟩⟩, hf.f4, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 20001230
    built := some true
    permitArea := some 105800
    landPermit := some true
    zone := some .otherUrban }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2004Du2073
