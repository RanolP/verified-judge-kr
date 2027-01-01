import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-09-21 선고 2016두60201 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-21_2016두60201.md` (sha256 `b042782eb5712adf…`).
원심: 서울고등법원 2016-10-26 선고 2016누34426, precedent-kr `세무/하급심/서울고등법원_2016-10-26_2016누34426.md` (sha256 `a9f1aa1eb59843d0…`).
제1심: 의정부지방법원 2016-01-19 선고 2015구합7833, precedent-kr `세무/하급심/의정부지방법원_2016-01-19_2015구합7833.md` (sha256 `0fd34a93aafe7ce9…`).
문장 대장: `docs/cit40/ledger/2016두60201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2016Du60201

namespace I1

/-!
## 쟁점 2016두60201-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s34] 원문: "법리를 오해함으로써 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: cancelYearScope, presaleNoPractice, rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2013. 5. 8. 이를 거부하였다" -/
  f1 : w.disp = true
  /-- [s14] 원문: "원고는 이 사건 아파트 등의 작업진행률과 분양률을 기준으로" -/
  f2 : w.item = .progress
  /-- [s16] 원문: "2011 사업연도에 약 17%, 2012 사업연도에 약 6%, 2013 사업연도에 약 11%가 해제되었다" -/
  f3 : ∃ d, w.cancelled = some d
  /-- [원심 서울고등법원 2016-10-26 선고 2016누34426 · a16] 원문: "사업연도를 매년 1. 1.부터 12. 31.까지로 정하고 있다"
  상급심에서 파기·배척되지 않음: 정관상 사업연도 사실이다. 원심은 파기됐지만 파기 사유는 시행령 제69조③의 적용시기와 특별한 사정의 법리(s34)이고 이 사실은 다투어지지 않았다. -/
  f4 : w.yStart = some 20090101
  /-- [s16] 원문: "이 사건 아파트 등의 분양계약은 수분양자들의 잔금 미지급 등으로 인하여" -/
  f5 : w.cancelGround = some .breach
  /-- [s16] 원문: "이 사건 아파트 등의 분양계약은" -/
  f6 : w.cancelContract = some .presale

theorem holding (w : World) (hf : Findings w) : ¬ w.specialReason → StruckX w := by
  intro hx
  obtain ⟨d, hd⟩ := hf.f3
  exact Or.inl ⟨hf.f1, Or.inr (.rescinded ⟨⟨d, hd⟩, .inl hf.f5, .inr ⟨_, hf.f4, by decide⟩, _, hf.f6, .inl rfl⟩ hx)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .progress
    cancelled := some 20120101
    yStart := some 20090101
    cancelGround := some .breach
    cancelContract := some .presale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2016Du60201
