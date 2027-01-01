import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-09-09 선고 2017도19025 (저작권법위반방조[저작재산권자의 이용허락 없이 전송되는 공중송신권 침해 게시물로 연결되는 링크를 이른바 ‘다시보기’ 링크 사이트 등에서 공중의 구성원에게 제공하는 행위가 공중송신권 침해의 방조가 되는지 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2021-09-09_2017도19025.md` (sha256 `df544d15ec164eaf…`).
문장 대장: `docs/copyright/ledger/2017도19025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2017Do19025

namespace I1

/-!
## 쟁점 2017도19025-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s63] 원문: "전송권(공중송신권) 침해행위의 구성요건인 ‘전송(공중송신)’에 해당하지 않기 때문에 전송권 침해가 성립하지 않는다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s133] 원문: "링크를 이 사건 사이트에 게시하였다" -/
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
## 쟁점 2017도19025-2 — 검증용(사후 검증)

법원의 결론: 링크에 의한 방조 성립
[s136] 원문: "공중송신권 침해의 방조범이 성립할 수 있다"

이 판결이 스스로 세운 법리로 증명함: link_aiding, upload_ongoing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s130] 원문: "성명불상자들은 저작재산권자의 이용허락 없이 해외 인터넷 동영상 공유사이트인 ‘(사이트명 1 생략)’ 등에 영화ㆍ드라마ㆍ예능프로그램 등인 이 사건 영상저작물을 업로드하여 게시하였다" -/
  f1 : w.othersUploadedWithoutLicense
  /-- [s134] 원문: "이 사건 사이트의 이용자들은 피고인이 게시한 링크를 통해 이 사건 영상저작물에 용이하게 접근할 수 있고" -/
  f2 : w.linkGaveEasyAccess
  /-- [s133] 원문: "그러한 범행을 충분히 인식하면서" -/
  f3 : w.knewInfringementWhileLinking
  /-- [s135] 원문: "이 사건 사이트는 피고인이 광고 수익을 얻기 위한 목적으로 개설하여 계속적으로 운영하는 저작권 침해물 링크 사이트로서, 피고인은 불특정 다수의 이용자들이 이 사건 영상저작물에 대한 링크를 손쉽게 찾을 수 있도록 링크를 영화ㆍ드라마ㆍ예능프로그램 등의 유형별로 구분하여 게시하고 이에 대한 검색기능을 제공하였다." -/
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

end I2

end VJK.Copyright.Ledger.Cases.C2017Do19025
