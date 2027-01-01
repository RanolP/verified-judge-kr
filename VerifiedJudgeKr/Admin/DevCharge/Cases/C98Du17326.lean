import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-07-23 선고 98두17326 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-07-23_98두17326.md` (sha256 `acabcece6bab4139…`).
문장 대장: `docs/devcharge5/ledger/98두17326.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du17326

namespace I1

/-!
## 쟁점 98두17326-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s12] 원문: "개발부담금부과대상이 되는 개발사업의 규모인 660㎡에 미치지 못하여 개발부담금부과대상에 해당하지 아니한다고 판단하였으며, 원심의 이와 같은 부가적 판단은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: changed_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 날 그 지목이 전(田)에서 대(垈)로 변경된 사실" -/
  f1 : w.kind = some .landCategory
  /-- [s8] 원문: "원고가 1995. 5. 18. 건축법 제8조의 규정에 의하여" -/
  f2 : w.permitDate = some 19950518
  /-- [s8] 원문: "도시계획구역인 판시 토지들" -/
  f3 : w.zone = some .metroUrban ∨ w.zone = some .otherUrban
  /-- [s8] 원문: "전 623㎡를 말함, 이하 같음]의 지목변경을 신청하여 같은 날 그 지목이 전(田)에서 대(垈)로 변경된 사실" -/
  f4 : w.changedArea = some 62300

theorem holding (w : World) (hf : Findings w) : ¬ Combined w → ¬ Covered w := by
  have hb : baseArea w = some 62300 := by simp [baseArea, hf.f1, hf.f4]
  rcases hf.f3 with hz | hz
  · exact not_covered_of_below w ⟨66000, 62300, ⟨19950518, hf.f2, Or.inr ⟨_, hz, by simp [threshold, ordinaryThreshold]⟩⟩, hb, by decide⟩
  · exact not_covered_of_below w ⟨99000, 62300, ⟨19950518, hf.f2, Or.inr ⟨_, hz, by simp [threshold, ordinaryThreshold]⟩⟩, hb, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 19950518
    zone := some .metroUrban
    changedArea := some 62300 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du17326
