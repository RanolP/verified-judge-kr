import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-02-11 선고 2009다79897 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-02-11_2009다79897.md` (sha256 `3c4f05281febef8f…`).
원심: 광주지방법원 2009-09-17 선고 2009나118, precedent-kr `민사/하급심/광주지방법원_2009-09-17_2009나118.md` (sha256 `6be98479ea4bb0d9…`).
문장 대장: `docs/tort766/ledger/2009다79897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da79897

namespace I1

/-!
## 쟁점 2009다79897-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (other): 순환: 법정대리인이 손해 및 가해자를 알았는가, 그래서 성년이 된 2005. 4. 25.경까지 단기시효가 진행하지 않았는가가 상고이유(s10)로 다툰 점이다. s12의 그 판단을 knewOn의 전제로 받으면 ¬ ShortLapsed w는 날짜 계산만 남는다. 미성년 피해자의 안 날을 법정대리인의 인식으로 정하는 법리(s11)는 규칙에 없다. 소 제기일(2007. 9. 20.)은 원심 a37에서 옮겼다. 제766조 제3항(MinorTolled)은 2020. 10. 20. 시행이라 이 판결의 근거가 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고의 피고에 대한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s12] 원문: "피고로부터 위와 같이 간음을 당할 당시 만 15세로서 미성년자이던 원고" -/
  f2 : w.minorSexual = true
  /-- [s12] 원문: "원고가 성년이 된 2005. 4. 25.경" -/
  f3 : w.majorityDate = some 20050425
  /-- [원심 광주지방법원 2009-09-17 선고 2009나118 · a37] 원문: "원고의 이 사건 소는 그로부터 3년이 경과되지 아니한 2007. 9. 20. 제기되었음이 기록상 명백하므로"
  상급심이 수긍함: [s12] "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고" -/
  f4 : w.claimDate = some 20070920

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고의 법정대리인이 원고의 피해사실 및 그 가해자를 알았다고 볼 만한 증거가 없으므로, 원고가 성년이 된 2005. 4. 25.경까지는 원고의 피고에 대한 손해배상청구권의 소멸시효는 진행되지 않았다고 판단하여" -/
  a1 : ∀ k, w.knewOn k → 20050425 ≤ k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    minorSexual := true
    majorityDate := some 20050425
    claimDate := some 20070920 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨fun _ h => h.elim⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da79897
