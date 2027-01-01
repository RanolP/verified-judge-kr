import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-03-11 선고 2009다5643 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2010-03-11_2009다5643.md` (sha256 `4780e74299c79705…`).
문장 대장: `docs/copyright/ledger/2009다5643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Da5643

namespace I1

/-!
## 쟁점 2009다5643-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s22] 원문: "원심 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: link_no_exhibition, link_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원래의 이미지가 저장된 주소에 연결(link)하는 방법으로" -/
  f1 : w.providedLinkOnly

theorem holding (w : World) (hf : Findings w) : NotInfringes w .link := by
  exact .noUse (.link hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedLinkOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다5643-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s28] 원문: "성명표시권을 침해하였다고 볼 수 없다는 취지로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: attribution_needs_use, link_no_exhibition, link_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원래의 이미지가 저장된 주소에 연결(link)하는 방법으로" -/
  f1 : w.providedLinkOnly

theorem holding (w : World) (hf : Findings w) : NoAttributionBreach w := by
  exact .noUse (.link hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedLinkOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009다5643-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s35] 원문: "방조에 의한 공동불법행위자로서의 책임을 지울 수 없다고 본 원심판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: osp_duty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "회원인 이용자들이 ‘블로그’, ‘카페’, ‘포토앨범’ 게시판에 올린(upload)" -/
  f1 : w.onlyHostedMemberPosts

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "타인의 저작권을 침해하는 것인지 여부를 쉽게 알 수 없었을 뿐만 아니라" -/
  a1 : ¬ w.infringementEasilyKnown
  /-- [s34] 원문: "인식할 수 있었음이 외관상 명백히 드러난다고 볼 만한 사정을 기록상 찾아 볼 수도 없어" -/
  a2 : ¬ w.postingAwarenessApparent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoOmissionAiding w := by
  exact .noDuty hf.f1 (.notApparent ha.a1 ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyHostedMemberPosts := True
    infringementEasilyKnown := False
    postingAwarenessApparent := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Copyright.Ledger.Cases.C2009Da5643
