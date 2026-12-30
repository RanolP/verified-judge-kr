import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울고등법원 2011-01-14 선고 2010누26249 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-01-14_2010누26249.md` (sha256 `80427bb73d311fba…`).
문장 대장: `docs/med66/ledger/2010누26249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2010Nu26249

namespace I1

/-!
## 쟁점 2010누26249-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s28] 원문: "이 사건의 경우에 의료법 제66조 제1항 제3호를 적용할 수는 없다"

**미증명** (rule_conflict): 법원은 제3호를 진찰 없이 쓴 진단서와 진단 내용이 거짓인 진단서에만 적용하고 작성명의만 다른 진단서에는 적용하지 않았다. 규칙은 상고심 2011두4794의 법리(false_signer)에 따라 작성명의가 거짓인 진단서도 거짓 진단서로 보므로, 옮긴 사실에서는 반대로 SuspGroundMet w가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2010. 3. 8. 원고에 대하여" -/
  f1 : w.dispDate = some 20100308
  /-- [s17] 원문: "의료법 제66조 제1항 제3호를 위반하여 진단서를 거짓으로 작성하였다는 이유로" -/
  f2 : w.ground = some .falseDoc
  /-- [s15] 원문: "4명에 대한 각 진단서(이하 ‘이 사건 각 진단서’라고 한다)" -/
  f3 : w.docKind = some .certificate
  /-- [s28] 원문: "원고는 직접 환자들을 진찰하고 진찰한 내용에 따라 이 사건 각 진단서를 작성·발급하였으므로" -/
  f4 : w.actor = some .self
  /-- [s28] 원문: "원고는 직접 환자들을 진찰하고" -/
  f5 : w.examined = some true
  /-- [s15] 원문: "원고가 아닌 ‘○○정형외과의원 원장 소외 1’을 작성 명의자로 하여 발급되었다" -/
  f6 : w.signerTrue = some false
  /-- [s35] 원문: "이 사건 각 진단서는 원고의 진단내용에 따라 작성되었고 그 기재에 허위의 내용이 없는 사실" -/
  f7 : w.contentTrue = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20100308
    ground := some .falseDoc
    docKind := some .certificate
    actor := some .self
    examined := some true
    signerTrue := some false
    contentTrue := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2010Nu26249
