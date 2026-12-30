import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2023-06-29 선고 2022다300248 (부당이득반환)

원문: precedent-kr `민사/대법원/대법원_2023-06-29_2022다300248.md` (sha256 `d95ab2ca8469c976…`).
문장 대장: `docs/mort360/ledger/2022다300248.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2022Da300248

namespace I1

/-!
## 쟁점 2022다300248-1 — 검증용(사후 검증)

법원의 결론: 그 채권은 근저당권으로 담보되지 않는다
[s23] 원문: "그 경비용역비 부분은 이미 피담보채권이 확정된 이후의 것으로서 이 사건 근저당권에 의하여 담보될 수 없고"

**미증명** (vocab_gap): 경매신청으로 확정된 점은 증명된다. 다툰 점은 신청 뒤에 생긴 경비용역비가 새 원금채권인지 기존 원금의 부대채권인지인데, 채권의 이 성질을 담는 어휘가 없다. arisenAfter는 원본의 발생을 뜻하므로 신청 뒤 발생을 그대로 적으면 원금채권이라는 다툰 평가까지 받는 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "하나은행은 2020. 3. 6. 이 사건 공장에 관하여 광주지방법원 2020타경3329호로 임의경매를 신청하여" -/
  f1 : w.event .ownAuction = some 20200306
  /-- [s12] 원문: "2020. 3. 9. 경매법원으로부터 경매개시결정을 받았는데" -/
  f2 : w.commenced = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fixes w .ownAuction := by
  exact ⟨Or.inl ⟨_, hf.f1⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .ownAuction then some 20200306 else none
    commenced := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다300248-2 — 검증용(사후 검증)

법원의 결론: 그 채권은 근저당권으로 담보되지 않는다
[s23] 원문: "민법 제360조에서 정한 근저당권의 실행비용 등에 해당한다고 볼 수도 없다"

**미증명** (rule_gap): 경비용역비가 민법 제360조의 실행비용 등에 해당하는지 정하는 규칙이 없다. 법원도 이유를 따로 밝히지 않고 해당하지 않는다고만 하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "하나은행은 2020. 3. 6. 이 사건 공장에 관하여 광주지방법원 2020타경3329호로 임의경매를 신청하여" -/
  f1 : w.event .ownAuction = some 20200306
  /-- [s12] 원문: "2020. 3. 9. 경매법원으로부터 경매개시결정을 받았는데" -/
  f2 : w.commenced = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fixes w .ownAuction := by
  exact ⟨Or.inl ⟨_, hf.f1⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .ownAuction then some 20200306 else none
    commenced := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022다300248-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "이 부분 경비용역비 및 그 지연손해금은 근저당권의 피담보채권액에 포함될 여지는 있다"

**미증명** (court_undetermined): 법원은 확정 전 발생분이 피담보채권액에 포함될 여지가 있다고만 하고 심리미진으로 파기환송하였다. 확정과 그 전 발생만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "하나은행은 2020. 3. 6. 이 사건 공장에 관하여 광주지방법원 2020타경3329호로 임의경매를 신청하여" -/
  f1 : w.event .ownAuction = some 20200306
  /-- [s12] 원문: "2020. 3. 9. 경매법원으로부터 경매개시결정을 받았는데" -/
  f2 : w.commenced = some true
  /-- [s24] 원문: "2020. 3. 6. 이전까지 발생한 경비용역비 채권 부분은 피담보채권의 확정 전에 발생하였으므로" -/
  f3 : w.arisenAfter .ownAuction = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fixes w .ownAuction ∧ AroseBefore w .ownAuction := by
  exact ⟨⟨Or.inl ⟨_, hf.f1⟩, hf.f2⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .ownAuction then some 20200306 else none
    commenced := some true
    arisenAfter := fun c => if c = .ownAuction then some false else none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Mortgage.Cases.C2022Da300248
