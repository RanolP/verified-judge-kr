import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1995-06-30 선고 95도825 (특정경제범죄가중처벌등에관한법률위반(공갈),폭력행위등처벌에관한법률위반,공정증서원본불실기재,공정증서원본불실기재행사,사문서위조,사문서위조행사,공갈,권리행사방해)

원문: precedent-kr `형사/대법원/대법원_1995-06-30_95도825.md` (sha256 `3961928a933b725d…`).
문장 대장: `docs/agg3/ledger/95도825.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C95Do825

namespace I1

/-!
## 쟁점 95도825-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s17] 원문: "위 법 제3조 제1항 제2호에 해당되는 점은 다름이 없고"

**미증명** (no_facts): 순환: 다툰 점이 이득액이고, 근저당권을 뺀 합계 7억 2천만 원은 그 판단의 결론이다. 약속어음 6억 원을 뺀 나머지 갈취 내역은 판결문에 없어 재료에서 계산할 수 없다. 이미 갈취한 채권을 담보하는 근저당권은 이득액에 더하지 않는다는 법리(s14~s16)도 규칙에 없다. 또 범행일도, 적용 법률이 '개정되기 전의 것'이라는 표기도 판결문에 없어 적용할 시행본(Applies)을 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "위 법 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [m3] 원문: "형법 제350조" -/
  f2 : w.base = some .extortion
  /-- [s14] 원문: "액면금 합계금 6억 원의 약속어음을 갈취한 후" -/
  f3 : ⟨.note 600000000, .self, none, none, none⟩ ∈ w.acts
  /-- [s3] 원문: "1995.2.28. 선고" -/
  f4 : w.lowerOn = some 19950228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "피고인들의 판시 각 범죄사실을 인정한 원심의 조치에 수긍이 가고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ ∃ a ∈ w.acts, a.gain.value = 600000000 := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], _, hf.f3, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .extortion
    acts := [⟨.note 600000000, .self, none, none, none⟩]
    lowerOn := some 19950228
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C95Do825
