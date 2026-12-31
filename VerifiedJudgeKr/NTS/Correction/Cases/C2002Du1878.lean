import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-04-20 선고 2002두1878 (경정결정신청거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-20_2002두1878.md` (sha256 `4146c9ddc9ce1d97…`).
원심: 서울고등법원 2002-01-11 선고 2001누6823, precedent-kr `일반행정/하급심/서울고등법원_2002-01-11_2001누6823.md` (sha256 `b0f3634b1b543790…`).
문장 대장: `docs/nts22/ledger/2002두1878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2002Du1878

namespace I2

/-!
## 쟁점 2002두1878-2 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s14] 원문: "소득금액변동통지는 원천징수의무자인 법인의 납세의무에 직접 영향을 미치는 과세관청의 행위로서, 항고소송의 대상이 되는 조세행정처분이라고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: notice_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2002-01-11 선고 2001누6823 · a14] 원문: "대표이사에게 귀속된 상여로 보고서, 1999. 5. 19. 피고에게 소득금액변동통지서에 의하여 그 내용을 통지하였다"
  상급심에서 파기·배척되지 않음: 기초사실의 통지·원천징수 경위는 다툼이 없었고, 대법원은 이를 바탕으로 통지의 처분성에 관한 법률판단만 달리해 파기했다(s12, s16). -/
  f1 : w.disposedAsIncome = some true
  /-- [원심 서울고등법원 2002-01-11 선고 2001누6823 · a16] 원문: "원고는 이 사건 소득금액변동통지서에 따라 당시 대표이사였던 송길헌, 유성근 등에 대한 인정상여금에 관하여 소득세 927,988,930원을 원천징수하여"
  상급심에서 파기·배척되지 않음: 기초사실의 통지·원천징수 경위는 다툼이 없었고, 대법원은 이를 바탕으로 통지의 처분성에 관한 법률판단만 달리해 파기했다(s12, s16). -/
  f2 : w.noticeTo = some .withholder

theorem holding (w : World) (hf : Findings w) : NoticeIsDisposition w := by
  exact ⟨hf.f1, .withholder, hf.f2, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    noticeTo := some .withholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2002Du1878
