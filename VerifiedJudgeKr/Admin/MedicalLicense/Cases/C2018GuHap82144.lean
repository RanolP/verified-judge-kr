import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2019-08-29 선고 2018구합82144 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2019-08-29_2018구합82144.md` (sha256 `6fe74f50db23658a…`).
문장 대장: `docs/med66/ledger/2018구합82144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2018GuHap82144

namespace I1

/-!
## 쟁점 2018구합82144-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s45] 원문: "원고가 구 의료법 제17조 제1항을 위배하였다고 볼 수 없다"

**미증명** (vocab_gap): 순환: 원고가 자기 명의로 처방전이 나가는 것을 인식하고 용인했는지가 바로 다툰 점이고(s44, s45, s51), 원고의 동의가 없었다는 말은 그 점에 대한 법원의 판단 문장에 있다. 이를 받아 사유가 없다고 하면 다툰 점의 결론을 전제로 받게 된다. 용인을 옮길 어휘도 없다. 원고가 시킨 경우가 아니면 사유가 설 수 없다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2016. 7. 13. 원고에게" -/
  f1 : w.dispDate = some 20160713
  /-- [s33] 원문: "원고는 2015. 2. 22. 이 사건 의원에 출근하지 않았고" -/
  f2 : w.actDate = some 20150222
  /-- [s10] 원문: "제17조 제1항, 제66조 제1항 제10호에 근거하여" -/
  f3 : w.ground = some .other
  /-- [s33] 원문: "환자들을 진찰하고 처방전을 발행하였다" -/
  f4 : w.docKind = some .prescription
  /-- [s33] 원문: "이 사건 의원의 부원장인 의사 소외 1과 대진의 소외 2는 같은 날 이 사건 의원에서 근무하면서 환자들을 진찰하고 처방전을 발행하였다" -/
  f5 : w.actor = some .employee
  /-- [s34] 원문: "‘처방의료인 성명’이 원고로 기재되어 있었다" -/
  f6 : w.signerTrue = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SuspGroundMet w → w.ordered = some true := by
  rintro ⟨h, _⟩
  rcases h with h | h
  · rw [hf.f5] at h; cases h
  · exact h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20160713
    actDate := some 20150222
    ground := some .other
    docKind := some .prescription
    actor := some .employee
    signerTrue := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2018GuHap82144
