import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-03-11 선고 2009다4343 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2010-03-11_2009다4343.md` (sha256 `e27de7f36534ea4c…`).
문장 대장: `docs/copyright/ledger/2009다4343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Da4343

namespace I1

/-!
## 쟁점 2009다4343-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s12] 원문: "원심판단은 정당한 것으로 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: link_no_exhibition, link_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원래 이미지가 저장된 인터넷 주소에 연결(link)하여 원래의 웹페이지의 모습을 각 보여 주는 방식" -/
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
## 쟁점 2009다4343-2 — 보정용

법원의 결론: 결론 없음
[s21] 원문: "채증법칙을 위반하여 사실을 오인함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 서버 직접 저장을 단정할 수 없다며 원심의 침해 인정을 파기환송하였다. 침해 여부의 결론은 환송심에 남았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "썸네일 이미지와 원래 이미지가 저장된 인터넷 주소를 자신의 서버에 저장해 두었다가" -/
  f1 : w.storedThumbAndAddressOnly

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    storedThumbAndAddressOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009다4343-3 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s26] 원문: "피고가 원고의 성명표시권을 침해하였다거나 출처명시의무를 위반하였다고 보기 어렵다고 본 결론 자체는 정당하므로"

이 판결이 스스로 세운 법리로 증명함: attribution_needs_use, stored_image_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 썸네일 이미지와 원래 이미지가 저장된 인터넷 주소를 자신의 서버에 저장해 두었다가" -/
  f1 : w.storedThumbAndAddressOnly

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "자신이 직접 관리하는 서버 등의 유형물에 저장하였다고 단정하기에 부족하다" -/
  a1 : ¬ w.serverStorageProven

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoAttributionBreach w ∧ NoSourceDutyBreach w := by
  exact ⟨.noUse (.notShownStored hf.f1 ha.a1), .noUse (.notShownStored hf.f1 ha.a1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    storedThumbAndAddressOnly := True
    serverStorageProven := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2009다4343-4 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s36] 원문: "방조에 의한 공동불법행위자로서의 책임을 지울 수 없다고 본 원심판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: osp_duty, stored_image_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "올릴(upload) 수 있는 전자게시판 서비스를 제공" -/
  f1 : w.onlyHostedMemberPosts
  /-- [s30] 원문: "썸네일 이미지를 추출하여 별도로 피고의 서버에 저장한 다음" -/
  f2 : w.storedThumbAndAddressOnly

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "자신이 직접 관리하는 서버 등의 유형물에 저장하였다고 단정하기에 부족하다" -/
  a1 : ¬ w.serverStorageProven
  /-- [s35] 원문: "타인의 저작권을 침해하는 것인지 여부를 쉽게 알 수 없었을 뿐만 아니라" -/
  a2 : ¬ w.infringementEasilyKnown
  /-- [s35] 원문: "인식할 수 있었음이 외관상 명백히 드러난다고 볼 만한 사정을 기록상 찾아 볼 수도 없어" -/
  a3 : ¬ w.postingAwarenessApparent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoOmissionAiding w ∧ LinkedImageNotDirectlyInfringed w .reproduction ∧ LinkedImageNotDirectlyInfringed w .interactiveTransmission ∧ LinkedImageNotDirectlyInfringed w .exhibition := by
  exact ⟨.noDuty hf.f1 (.notApparent ha.a2 ha.a3), .notShownStored hf.f2 ha.a1 (.inl rfl),
    .notShownStored hf.f2 ha.a1 (.inr (.inl rfl)), .notShownStored hf.f2 ha.a1 (.inr (.inr rfl))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyHostedMemberPosts := True
    storedThumbAndAddressOnly := True
    serverStorageProven := False
    infringementEasilyKnown := False
    postingAwarenessApparent := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Copyright.Ledger.Cases.C2009Da4343
