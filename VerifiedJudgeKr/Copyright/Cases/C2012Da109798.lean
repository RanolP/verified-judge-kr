import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-04-09 선고 2012다109798 (손해배상금)

원문: precedent-kr `민사/대법원/대법원_2015-04-09_2012다109798.md` (sha256 `6e24be67471d5eee…`).
문장 대장: `docs/copyright/ledger/2012다109798.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2012Da109798

namespace I1

/-!
## 쟁점 2012다109798-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s14] 원문: "원고에게 대항할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: trustee_license
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 1 회사에게 이 사건 음악저작물에 관하여 이용허락을 한 사실" -/
  f1 : w.licenseOnlyFromTrustee
  /-- [s13] 원문: "2004. 4. 6.자로 해지되었다" -/
  f2 : w.trustTerminated
  /-- [s14] 원문: "노래반주기와 노래반주기용 DVD 타이틀 제조에 이용하는 행위" -/
  f3 : w.madeIntoMediaProducts

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "특별한 사정이 있다고 할 수도 없다" -/
  a1 : ¬ w.trusteeLicenseSucceeded
  /-- [s14] 원문: "이 사건 음악저작물의 저작권이 원저작권자인 원고에게 이전된 이상" -/
  a2 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .reproduction := by
  exact ⟨.undisputed ha.a2, .reverted hf.f2, .mediaProducts hf.f3, .trusteeLicenseEnded hf.f1 hf.f2 ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    licenseOnlyFromTrustee := True
    trustTerminated := True
    madeIntoMediaProducts := True
    trusteeLicenseSucceeded := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다109798-2 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s19] 원문: "원심의 판단은 정당하고"

**미증명** (rule_gap): 녹음파일 저장의 복제 주체가 이용자인지 업체인지다. "이용자의 복제행위에 의한 것"이 곧 결론이고 주체를 가리는 일반 법리가 판결문에 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2012다109798-3 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s23] 원문: "‘사적 이용을 위한 복제’에 관한 법리를 오해"

**미증명** (rule_gap): 서버 저장·다운로드 서비스가 이용자의 사적 복제를 돕는 서버 제공에 불과한지다. [s22]의 사정(관리권한 없음, 영리, 불특정 다수)을 종합한 판단이고, 업체를 복제 주체로 보는 일반 요건이 규칙에 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2012다109798-4 — 검증용(사후 검증)

법원의 결론: 동일성유지권 침해 아님
[s28] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): "일반적으로 통용되는 범위"를 넘는 변경인지가 다툼이다. 범위 안이라는 결론뿐이다. 빠진 사실: 일반적으로 통용되는 변경 범위. 이 사건 변경의 내용(원곡과 다른 코러스·랩·의성어 삽입)은 [s27]에 있다.
-/

end I4

namespace I5

/-!
## 쟁점 2012다109798-5 — 검증용(사후 검증)

법원의 결론: 동일성유지권 침해 아님
[s32] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): [s30]의 법리 요건 가운데 "이용되는 부분에 변경이 없다", "통상적 이용방법"에 해당하는 사실이 악보 미리보기에 관해 적혀 있지 않다. 빠진 사실: 악보 미리보기에서 이용 부분에 변경이 있는지와 그 이용방법이 통상적인지.
-/

end I5

namespace I6

/-!
## 쟁점 2012다109798-6 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s42] 원문: "고의 또는 과실이 있다고 판단한 것은 정당하고"

**미증명** (no_facts): 서비스 운영 주체가 누구인지가 다툼이다. "운영한 것은 피고 3 회사"라는 것이 곧 그 판단이고 근거 사실이 적혀 있지 않다. 빠진 사실: 서비스를 누가 기획·관리하고 수익을 얻었는지.
-/

end I6

end VJK.Copyright.Ledger.Cases.C2012Da109798
