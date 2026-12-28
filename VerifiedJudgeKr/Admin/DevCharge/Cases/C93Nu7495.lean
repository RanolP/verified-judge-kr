import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-03-22 선고 93누7495 (발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-03-22_93누7495.md` (sha256 `850b3877c14bf4b3…`).
문장 대장: `docs/devcharge5/ledger/93누7495.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu7495

namespace I1

/-!
## 쟁점 93누7495-1 — 보정용

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 잘못됐다
[s12] 원문: "1990. 10. 20.을 개발사업완료시점으로 보지 아니하고 늦어도 위 중간검사를 받기 전(법 시행일인 1990.1.1. 이전임이 분명하다)에 이 사건 토지를 개발사업의 목적용도로 사용을 개시한 것으로 보아"

이 판결이 스스로 세운 법리로 증명함: build_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1993.6.11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true
  /-- [s12] 원문: "동 조항이 정하는 바의 완료시점인 원고들이 건축한 아파트와 연립주택에 대한 가사용승인을 받은 1990. 10. 20." -/
  f2 : w.assumedEnd = some .tempUse
  /-- [s12] 원문: "아파트와 연립주택의 건축공사를 착공하여 그 기초공사를 마치고 구 건축법(1991.5.31. 법률 제4381호로 전문 개정되기 전의 것) 제7조의2의 규정에 따라 중간검사를 받은 사실" -/
  f3 : w.startEarlier = some true
  /-- [s12] 원문: "주택건설사업계획의 승인을 받아" -/
  f4 : w.planApproved = some true
  /-- [s12] 원문: "이 사건 토지를 벌목하고 굴삭기와 덤프트럭을 이용하여 평탄화시켜" -/
  f5 : w.landWork = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "평탄화시켜 1989. 7.초경까지 대지조성을 마친 후 아파트와 연립주택의 건축공사를 착공하여" -/
  a1 : w.developedThen

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EndWrong w := by
  exact ⟨.tempUse, hf.f2, Or.inl ⟨.buildStart, by decide, hf.f3, ha.a1, Or.inl (Or.inl hf.f1)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    assumedEnd := some .tempUse
    startEarlier := some true
    planApproved := some true
    landWork := some true
    developedThen := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu7495
