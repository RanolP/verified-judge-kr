import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2012-01-27 선고 2010마1987 (공사중지가처분취소)

원문: precedent-kr `민사/대법원/대법원_2012-01-27_2010마1987.md` (sha256 `2b786b6e2139f2ff…`).
원심: 대전고등법원 2010-11-03 선고 2009카합11, precedent-kr `민사/하급심/대전고등법원_2010-11-03_2009카합11.md` (sha256 `200a48320f3772a7…`).
문장 대장: `docs/prov288/ledger/2010마1987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2010Ma1987

namespace I1

/-!
## 쟁점 2010마1987-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s12] 원문: "이 사건 가처분결정이 채무자의 신청에 따라 취소되어야 한다고 본 것은 결국 정당하고"

이 판결이 스스로 세운 법리로 증명함: admin_suit_not_main, inaction_notice, period_by_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 가처분취소 신청사건에 개정 민사집행법 제288조 제1항 제3호가 적용되어야 한다고 보아" -/
  f1 : w.ground = some .noSuit
  /-- [s11] 원문: "2006. 7. 3. 채무자인 신청인에게 송달되었음을 알 수 있는데, 채무자에 대하여 탐광 및 채굴을 위한 굴진공사의 중지를 명한 위 가처분결정은 이른바 부작위를 명하는 가처분으로서" -/
  f2 : w.start = some (.inactionNotice 20060703)
  /-- [원심 대전고등법원 2010-11-03 선고 2009카합11 · a72] 원문: "피신청인들 중 일부는 신청인을 상대로 청주지방법원 충주지원에 2010. 5. 4. 소유권 등 방해배제의 소"
  상급심에서 파기·배척되지 않음: 원심은 이 민사소송의 제기일을 법원에 현저한 사실로 인정했다. 대법원이 판단한 재항고이유는 경과규정 해석과 행정소송이 본안의 소인지뿐이고, 민사소송의 제기일은 다루지 않았으며 재항고를 기각했다. -/
  f3 : w.action = some (.suit 20100504)
  /-- [s11] 원문: "이를 인용한 가처분결정은 2006. 6. 21. 발령되어" -/
  f4 : w.form = some .decision

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 가처분결정은 효력발생 시점에 실질적으로 집행된 것과 동일한 상태에 이르렀다고 할 것이어서" -/
  a1 : w.execAtNotice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  refine ⟨20060703, ?_, Or.inl (by decide), ?_⟩
  · simp [StartsOn, hf.f2, ha.a1]
  · simp only [hf.f3]
    rw [suitYears_three w (by decide) hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.inactionNotice 20060703)
    action := some (.suit 20100504)
    form := some .decision
    execAtNotice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2010Ma1987
