import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-06-29 선고 2007도2250 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2007-06-29_2007도2250.md` (sha256 `f6a0a13a970217c7…`).
문장 대장: `docs/badcheck2/ledger/2007도2250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do2250

namespace I1

/-!
## 쟁점 2007도2250-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s14] 원문: "이 사건 공소사실을 유죄로 인정한 제1심판결을 그대로 유지한 조치는 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 판결문은 "최종적 유예약정기한으로부터 6개월 이내에" 보충했다고만 하고 기한과 보충일의 날짜를 적지 않는다. FillExpired는 날짜로만 계산하므로 이 사실을 옮길 수 없다. 지급제시가 제시기간 안이었는지는 다툰 점이어서 법원의 결론을 전제로 받지 않았고, 거절 사유와 예견을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s14] 원문: "피고인이 차용금에 관한 담보로서" -/
  f2 : w.role = some .issuer
  /-- [s14] 원문: "이 사건 각 수표들을 발행한 사실" -/
  f3 : w.act = some .delivered
  /-- [s14] 원문: "액면금액이 특정되고 발행일이 백지로 된 이 사건 각 수표들" -/
  f4 : w.amountBlank = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ ¬ OverAuthority w := by
  exact ⟨Or.inl ⟨.issuer, hf.f2, by simp⟩, hf.f3, by simp [OverAuthority, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    amountBlank := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2007Do2250
