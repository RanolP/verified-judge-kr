import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-06-08 선고 97누17902 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-06-08_97누17902.md` (sha256 `0ddcb5727f747708…`).
문장 대장: `docs/devcharge5/ledger/97누17902.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu17902

namespace I1

/-!
## 쟁점 97누17902-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s8] 원문: "개발부담금 부과대상 규모인 3,300㎡에 미달하여 개발부담금 부과대상이 아니라는 취지로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: first_permit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "농지 부분인 2,561㎡에 대하여는 농지전용허가를 받아서 시행하는 것으로" -/
  f1 : w.kind = some .landForming
  /-- [s8] 원문: "임야 부분에 대한 산림훼손허가를 1993. 7. 29. 받았으므로" -/
  f2 : w.permitDate = some 19930729
  /-- [s8] 원문: "공장부지로 조성될 토지 3,008㎡" -/
  f3 : w.permitArea = some 300800

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "개정 전 시행령 제4조 제1항 제2호에서 규정하는" -/
  a1 : w.zone = some .otherUrban ∨ w.zone = some .nonUrban

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BelowAlone w := by
  have hb : baseArea w = some 300800 := by simp [baseArea, hf.f1, hf.f3]
  rcases ha.a1 with hz | hz
  · exact ⟨330000, 300800, ⟨19930729, hf.f2, Or.inr ⟨_, hz, by simp [threshold]⟩⟩, hb, by decide⟩
  · exact ⟨330000, 300800, ⟨19930729, hf.f2, Or.inr ⟨_, hz, by simp [threshold]⟩⟩, hb, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landForming
    permitDate := some 19930729
    permitArea := some 300800
    zone := some .nonUrban }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu17902
