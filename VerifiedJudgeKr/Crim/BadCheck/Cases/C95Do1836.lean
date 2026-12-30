import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-11-28 선고 95도1836 (특정경제범죄가중처벌등에관한법률위반(사기, 인정된죄명 상습사기)·부정수표단속법위반·폭력행위등처벌에관한법률위반(일부인정된죄명 상해)·상해)

원문: precedent-kr `형사/대법원/대법원_1995-11-28_95도1836.md` (sha256 `ed4fc99f6c37cba2…`).
문장 대장: `docs/badcheck2/ledger/95도1836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C95Do1836

namespace I1

/-!
## 쟁점 95도1836-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "법리를 오해하여 심리를 다하지 아니함으로써 판결결과에 영향을 미친 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 확인서를 낸 사람이 환수받아 소지하다 분실한 소지인인지 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "부정수표단속법 제2조 제2항 위반죄를 유죄로 인정한 제1심" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "1995. 4. 10." -/
  f2 : w.wishedOn = some 19950410
  /-- [s13] 원문: "1심선고일 전인" -/
  f3 : w.wishTiming = some .beforeFirstJudgment
  /-- [s15] 원문: "같은 법 제2조 제4항에 관한 법리를 오해하여" -/
  f4 : w.barInForceAtRuling = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BarApplies w ∧ InTime w w.wishTiming w.wishedOn := by
  exact ⟨⟨Or.inl hf.f1, Or.inl hf.f4⟩, by simp [InTime, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wishedOn := some 19950410
    wishTiming := some .beforeFirstJudgment
    barInForceAtRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C95Do1836
