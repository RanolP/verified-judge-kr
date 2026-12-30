import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대전고등법원 2010-11-03 선고 2009카합11 (공사 중지 가처분 취소)

원문: precedent-kr `민사/하급심/대전고등법원_2010-11-03_2009카합11.md` (sha256 `200a48320f3772a7…`).
문장 대장: `docs/prov288/ledger/2009카합11.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2009KaHap11

namespace I1

/-!
## 쟁점 2009카합11-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s109] 원문: "제288조 제1항 제3호 규정의 취소사유가 인정되는바"

이 판결이 스스로 세운 법리로 증명함: admin_suit_not_main
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s109] 원문: "제288조 제1항 제3호 규정의 취소사유가 인정되는바, 나머지 취소사유에 관한 주장에 관하여 판단할 필요 없이" -/
  f1 : w.ground = some .noSuit
  /-- [s21] 원문: "이 사건 가처분결정은 2006. 7. 3. 채무자인 신청인에게 송달되었다" -/
  f2 : w.start = some (.inactionNotice 20060703)
  /-- [s72] 원문: "피신청인들 중 일부는 신청인을 상대로 청주지방법원 충주지원에 2010. 5. 4. 소유권 등 방해배제의 소" -/
  f3 : w.action = some (.suit 20100504)
  /-- [s17] 원문: "내용의 가처분결정" -/
  f4 : w.form = some .decision

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "이 사건 가처분결정은 2006. 7. 3. 집행이 되었으므로" -/
  a1 : w.execAtNotice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  refine ⟨20060703, ?_, Or.inl (by decide), ?_⟩
  · simp [StartsOn, hf.f2, ha.a1]
  · simp only [hf.f3]
    rw [suitYears_three w (by decide) hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.inactionNotice 20060703)
    action := some (.suit 20100504)
    form := some .decision
    execAtNotice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2009KaHap11
