import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2024-05-30 선고 2021두58202 (요양급여및급여비용불인정처분취소청구[의료기관의 공동개설자 중 1명이 의사면허 자격정지 처분을 받은 기간에 해당 의료기관이 국민건강보험법상의 요양기관 내지 의료급여법상 의료급여기관의 자격을 갖는지 여부가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2024-05-30_2021두58202.md` (sha256 `065a9135e1c48a2c…`).
문장 대장: `docs/med66/ledger/2021두58202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2021Du58202

namespace I1

/-!
## 쟁점 2021두58202-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s27] 원문: "이 사건 처분기간 동안 이 사건 의료기관은 의료법 제66조 제3항에 따라 의료업을 할 수 없기 때문에"

이 판결이 스스로 세운 법리로 증명함: co_opener
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "의료법 제66조 제1항 제7호를 위반하였다.’는 이유로 소외인에게 2018. 8. 1.부터 2018. 10. 31.까지 3개월의 의사면허 자격정지 처분을 하였다" -/
  f1 : w.openerSuspFrom = some 20180801
  /-- [s12] 원문: "의료법 제66조 제1항 제7호를 위반하였다.’는 이유로 소외인에게 2018. 8. 1.부터 2018. 10. 31.까지 3개월의 의사면허 자격정지 처분을 하였다" -/
  f2 : w.openerSuspTo = some 20181031
  /-- [s14] 원문: "2018. 8. 1.부터 2018. 9. 3.까지의 기간(이하 ‘이 사건 처분기간’이라고 한다)" -/
  f3 : w.clinicDate = some 20180801
  /-- [s23] 원문: "자격정지 처분을 받은 소외인이 공동개설자로 등록된 기간인 이 사건 처분기간" -/
  f4 : w.stillOpener = some true

theorem holding (w : World) (hf : Findings w) : ClinicBarred w := by
  exact ⟨_, _, _, hf.f1, hf.f2, hf.f3, by decide, by decide, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    openerSuspFrom := some 20180801
    openerSuspTo := some 20181031
    clinicDate := some 20180801
    stillOpener := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2021Du58202
