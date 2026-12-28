import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2009-10-15 선고 2007두20263 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-10-15_2007두20263.md` (sha256 `3d5feecb04c2043d…`).
문장 대장: `docs/devcharge5/ledger/2007두20263.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2007Du20263

namespace I1

/-!
## 쟁점 2007두20263-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s9] 원문: "개발부담금 부과대상사업에 해당하고"

이 판결이 스스로 세운 법리로 증명함: permit_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공부상 지목이 답에서 대지로 변경되었으므로, 이 사건 개발사업은" -/
  f1 : w.kind = some .landCategory
  /-- [s9] 원문: "이 사건 근린생활시설의 건축으로" -/
  f2 : w.built = some true
  /-- [s12] 원문: "이 사건 토지 전체가 1필지로서 그 지목이 답에서 대지로 변경되었으므로" -/
  f3 : w.categoryChanged = some true
  /-- [s9] 원문: "이 사건 토지 1,133㎡의 공부상 지목이 답에서 대지로 변경되었으므로" -/
  f4 : w.changedArea = some 113300
  /-- [s15] 원문: "최초 허가일인 2002. 8. 29." -/
  f5 : w.permitDate = some 20020829

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "제4조 제1항 제2호의 990㎡ 이상이어서" -/
  a1 : w.zone = some .otherUrban

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : KindMet w ∧ SizeMet w := by
  refine ⟨?_, 99000, 113300, ⟨20020829, hf.f5, Or.inr ⟨.otherUrban, ha.a1, by simp [threshold, ordinaryThreshold]⟩⟩, ?_, Or.inl (by decide)⟩
  · simp [KindMet, hf.f1, hf.f2, hf.f3, hf.f5]
  · simp [baseArea, hf.f1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    built := some true
    categoryChanged := some true
    changedArea := some 113300
    permitDate := some 20020829
    zone := some .otherUrban }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2007Du20263
