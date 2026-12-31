import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2007-11-16 선고 2005다55312 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2007-11-16_2005다55312.md` (sha256 `d083a9baba1408ef…`).
원심: 서울고등법원 2005-08-30 선고 2004나14279, precedent-kr `민사/하급심/서울고등법원_2005-08-30_2004나14279.md` (sha256 `0c1eeec9b76eeb06…`).
문장 대장: `docs/tort766/ledger/2005다55312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da55312

namespace I1

/-!
## 쟁점 2005다55312-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "‘불법행위를 한 날’은 위 판결이 확정된 2000. 9. 8.이고, ‘원고가 그로 인한 손해 및 가해자를 안 날’ 역시 그 무렵이라고 판단한 것은 정당하고, 거기에 상고이유의 주장과 같은 법리오해 등의 위법이 없다"

**미증명** (other): 순환: 피고의 상고이유 제2점(s18)이 다툰 것은 '불법행위를 한 날'(시효의 기산점)이 언제인가이고, 2000. 9. 8.에 비로소 손해가 현실화되었다는 s20은 바로 그에 대한 법원의 평가다. 그 평가를 tortOn의 전제로 받으면 ¬ Lapsed w는 날짜 계산만 남는다. 손해가 언제 현실화되었는지를 판결 확정 같은 사실에서 끌어내는 규칙은 없다. 소 제기일(2002. 2. 20.)은 원심 a60에서 옮겼다. 기산점 판단을 받았을 때 2005. 9. 8.까지는 장기 기간이 지나지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고의 피고에 대한 불법행위를 원인으로 하는 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s15] 원문: "피고 산하 ○○군 교육청 관리과 경리계 소속 지방기능직 10급 공무원인 소외인" -/
  f2 : w.debtor ≠ .privateParty
  /-- [원심 서울고등법원 2005-08-30 선고 2004나14279 · a60] 원문: "이 사건 소는 위 날짜부터 3년이 경과되기 전인 2002. 2. 20. 제기되었음이 기록상 분명하므로"
  상급심에서 파기·배척되지 않음: 피고의 상고이유 제2점은 기산점만 다투었고(s18~s20), 대법원은 기산점에 관한 원심 판단을 정당하다고 하고 상고를 기각했다. 소 제기일은 원심이 기록상 분명하다고 인정한 사실이고 다투어지지 않았다. -/
  f3 : w.claimDate = some 20020220

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "‘불법행위를 한 날’은 위 판결이 확정된 2000. 9. 8.이고" -/
  a1 : w.tortOn 20000908
  /-- [s20] 원문: "위 소송의 판결이 확정된 때에 비로소 손해의 결과발생이 현실화되었다고 볼 것이고, 원고 명의의 소유권이전등기의 말소를 명하는 판결이 2000. 9. 8. 확정되었음은 앞서 본 바와 같으므로" -/
  a2 : ∀ t, w.tortOn t → 20000908 ≤ t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20050908 → ¬ LongRunOut w c := by
  intro c hc ⟨_, t, ht, hlt⟩
  rw [longYears_of_public_debtor w hf.f2] at hlt
  have h : c ≤ addYears t 5 := Nat.le_trans hc (Nat.add_le_add_right (ha.a2 t ht) 50000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .localGov
    tortOn := fun d => d = 20000908
    claimDate := some 20020220 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2005Da55312
