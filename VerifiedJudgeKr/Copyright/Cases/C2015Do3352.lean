import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-07-09 선고 2015도3352 (부정경쟁방지및영업비밀보호에관한법률위반(영업비밀누설등)·저작권법위반[저작권법상 기술적 보호조치 사건])

원문: precedent-kr `형사/대법원/대법원_2015-07-09_2015도3352.md` (sha256 `028d56bd1e34b05b…`).
문장 대장: `docs/copyright/ledger/2015도3352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Do3352

namespace I2

/-!
## 쟁점 2015도3352-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s26] 원문: "공연권 침해에 의한 저작권법위반죄가 성립한다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: circumvented_license, indirect_principal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "무력화 장치가 사용된 사정을 모르는 노래방 영업주들로 하여금" -/
  f1 : w.usedCircumventionDevice
  /-- [s19] 원문: "음악저작권협회로부터 신곡의 판매 수량에 관계없이 정액제로 공연행위에 대하여 허락을 받은" -/
  f2 : w.managedByClaimant
  /-- [s23] 원문: "이들에게 무력화 장치를 공급한 것에 불과한 피고인들" -/
  f3 : w.suppliedCircumventionDevice
  /-- [s24] 원문: "무력화 장치가 사용된 사정을 모르는 노래방 영업주들" -/
  f4 : w.performersUnawareOfDevice

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건 보호조치를 통한 인증을 당연한 전제로 하고 있는 것" -/
  a1 : w.licensePremisedOnProtection
  /-- [s13] 원문: "음악저작물의 복제·배포에 관한 이용허락" -/
  a2 : w.workUndisputed
  /-- [s23] 원문: "실제로 공연행위를 한 사람은 공소외 노래방 영업주들" -/
  a3 : w.karaokeRoomPlayed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UnlawfulAct w .performance ∧ IndirectPrincipal w := by
  have h : UnlawfulAct w .performance := ⟨.undisputed ha.a2, .managed hf.f2, .karaoke ha.a3, .circumvented ha.a1 hf.f1⟩
  exact ⟨h, .unawarePerformers h hf.f3 hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedCircumventionDevice := True
    managedByClaimant := True
    suppliedCircumventionDevice := True
    performersUnawareOfDevice := True
    licensePremisedOnProtection := True
    workUndisputed := True
    karaokeRoomPlayed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2015Do3352
