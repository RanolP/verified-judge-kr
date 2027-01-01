import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-11-25 선고 2021도10903 (저작권법위반방조)

원문: precedent-kr `형사/대법원/대법원_2021-11-25_2021도10903.md` (sha256 `4850d5ffb6d6f347…`).
문장 대장: `docs/copyright/ledger/2021도10903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2021Do10903

namespace I1

/-!
## 쟁점 2021도10903-1 — 검증용(사후 검증)

법원의 결론: 링크에 의한 방조 성립
[s34] 원문: "공중송신권 침해의 방조범이 성립할 수 있다"

이 판결이 스스로 세운 법리로 증명함: link_aiding, upload_ongoing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "성명불상자는 저작재산권자의 이용허락 없이 해외 인터넷 동영상 공유사이트에 영화방송프로그램 등 공소사실 기재 영상저작물을 업로드하여 게시하였다" -/
  f1 : w.othersUploadedWithoutLicense
  /-- [s32] 원문: "이 사건 사이트의 이용자는 피고인들이 게시한 링크를 통해 위 영상저작물에 용이하게 접근할 수 있고" -/
  f2 : w.linkGaveEasyAccess
  /-- [s31] 원문: "그러한 범행을 충분히 인식하면서" -/
  f3 : w.knewInfringementWhileLinking
  /-- [s33] 원문: "피고인들이 광고수익을 얻기 위한 목적으로 개설하여 계속적으로 운영하는 저작권 침해물 링크 사이트로서" -/
  f4 : w.postedInfringingLinksForProfit

theorem holding (w : World) (hf : Findings w) : AidingByLink w := by
  exact .commercialLinking (.stillPosted hf.f1 hf.f2) hf.f3 hf.f4 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    othersUploadedWithoutLicense := True
    linkGaveEasyAccess := True
    knewInfringementWhileLinking := True
    postedInfringingLinksForProfit := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021도10903-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s46] 원문: "정당한 이유가 있다고 볼 수 없다"

**미증명** (rule_gap): 법률의 착오의 정당한 이유는 진지한 노력을 다했는지의 판단(s41)이고, 어떤 사실이면 부정되는지의 규칙이 없다. s48은 일시적 판례만으로는 부족하다는 것이어서 다른 사정까지 배척하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "관련 기관에 질의하여 회신을 받거나 법률전문가에게 자문을 받은 적은 없다" -/
  f1 : w.noInquiryOrLegalAdvice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noInquiryOrLegalAdvice := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2021Do10903
