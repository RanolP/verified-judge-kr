import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2017-10-23 선고 2017도5905 (아동·청소년의성보호에관한법률위반(강간)·성폭력범죄의처벌등에관한특례법위반(카메라등이용촬영)·상해·특수폭행)

원문: precedent-kr `형사/대법원/대법원_2017-10-23_2017도5905.md` (sha256 `d41de6d27f428a6e…`).
문장 대장: `docs/confisc48/ledger/2017도5905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2017Do5905

namespace I1

/-!
## 쟁점 2017도5905-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s11] 원문: "이 사건 동영상만을 몰수한 제1심판결을 그대로 유지한 원심의 판단에는 상고이유 주장과 같이 몰수와 폐기에 관한 법리를 오해한 잘못이 있다고 할 수 없다"

**미증명** (no_facts): 동영상의 소유·귀속(OwnerOk)과 유죄 판결이 있었다는 것(NexusOk)을 말하는 구절이 없다. 전자기록이 형법 제48조의 몰수 대상이라는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "형법 제48조 제1항 제2호가 정하는" -/
  f1 : w.basis = .code48
  /-- [s9] 원문: "동영상 촬영기능을 이용하여 피해자에 대한 강간범행 장면을 촬영하여 저장" -/
  f2 : w.asset = some .record
  /-- [s9] 원문: "피해자의 의사에 반하여 압수된 휴대전화기(증 제2호, 이하 ‘이 사건 휴대전화기’라고 한다)의 동영상 촬영기능을 이용하여 피해자에 대한 강간범행 장면을 촬영하여 저장(이하 ‘이 사건 동영상’이라고 한다)한 사실" -/
  f3 : w.link = some .generated
  /-- [s9] 원문: "압수된 휴대전화기(증 제2호" -/
  f4 : w.state = some .present
  /-- [s9] 원문: "강간범행 장면을 촬영하여 저장(이하 ‘이 사건 동영상’이라고 한다)" -/
  f5 : w.specified = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w := by
  simp [ObjectOk, IsThing, Obtained, hf.f1, hf.f2, hf.f3, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .record
    link := some .generated
    state := some .present
    specified := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017도5905-2 — 보정용

법원의 결론: 몰수·추징이 임의적이다(법원의 재량)
[s10] 원문: "이 사건 휴대전화기와 이 사건 동영상의 몰수 여부는 법원의 재량이므로"

**미증명** (other): 전제가 곧 결론이다. 근거 조항이 형법 제48조라는 것 하나로 Discretionary가 정의에서 바로 나온다. 실제로 다툰 것은 휴대전화기를 몰수하지 않고 동영상만 몰수한 것이 위법한지인데(s10, s11), 이를 적는 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "형법 제48조 제1항 제1호가 정하는" -/
  f1 : w.basis = .code48

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2017Do5905
