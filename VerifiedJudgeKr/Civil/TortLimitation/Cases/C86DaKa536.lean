import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1986-12-23 선고 86다카536 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1986-12-23_86다카536.md` (sha256 `c699c759ef29428f…`).
문장 대장: `docs/tort766/ledger/86다카536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C86DaKa536

namespace I1

/-!
## 쟁점 86다카536-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s12] 원문: "손해배상청구권의 소멸시효의 기산점에 관한 법리를 오해하였거나 아니면 그 심리를 다하지 아니함으로써 판결결과에 영향을 미친 위법을 저지른 것이라 할 것이므로"

**미증명** (court_undetermined): 대법원은 두개골 성형수술 비용과 1차 감정에서 밝혀진 기간의 항경련제 비용에 관해 '특단의 사정이 없는 한' 1982.1.20경 손해를 알았다고 봄이 상당하고 제소일(1985.2.2.)에는 3년이 지났음이 역수상 명백하다고 하면서도, 피고가 그 기산일을 주장한 것으로 '볼 여지가 있다'고만 하고, 원심이 이를 심리판단하지 않은 것이 법리오해 또는 심리미진이라며 파기환송했다(s11, s12). 이 부분 청구권이 시효로 소멸했다는 결론은 내지 않았다. 또 이 사건 청구가 불법행위에 기한 것이라고 글자로 말하는 인정사실 구절이 없어 w.basis를 옮기지 못했다(s14, s16의 '불법행위'는 일반 법리 부분이다). 안 날부터 3년이 지난 뒤에 소가 제기되었다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소송이 제기된 날임이 기록상 분명한 1985.2.2" -/
  f1 : w.claimDate = some 19850202

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "1982.1.20경 이미 그 손해를 알았다고 봄이 상당하다" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19820131

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ k c, w.knewOn k ∧ w.claimDate = some c ∧ addYears k 3 < c := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact ⟨k, 19850202, hk, hf.f1, addYears_lt_of_le hle (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19850202
    knewOn := fun d => d = 19820120 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨⟨19820120, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86다카536-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s14] 원문: "위 2차 신체감정결과 추가로 밝혀진 후유정도에 따른 손해에 관한 한 원심의 위와 같은 판단은 그 결론에 있어서 정당한 것으로 수긍되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소송이 제기된 날임이 기록상 분명한 1985.2.2" -/
  f1 : w.claimDate = some 19850202
  /-- [s9] 원문: "1982.11.15자 신체감정촉탁결과(이하 2차 감정결과라 한다)" -/
  f2 : w.laterFoundOn = some 19821115

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "2차 신체감정결과 밝혀진 원고의 후유증은 1차 신체감정결과만으로는 도저히 예견할 수 없을 정도로 현저히 무거운 것으로 보여지므로" -/
  a1 : w.laterUnforeseen

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  exact ⟨19850202, hf.f1, not_done_of_unknown (n := 19821115) (fun e he => .laterDamage _ hf.f2 ha.a1 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19850202
    laterFoundOn := some 19821115
    laterUnforeseen := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C86DaKa536
