import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-09-09 선고 2008다15865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-09-09_2008다15865.md` (sha256 `4f9a1b4bc3308871…`).
원심: 부산고등법원 2008-01-30 선고 2007나18102, precedent-kr `민사/하급심/부산고등법원_2008-01-30_2007나18102.md` (sha256 `c4d297fc0c71f55c…`).
문장 대장: `docs/tort766/ledger/2008다15865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2008Da15865

namespace I1

/-!
## 쟁점 2008다15865-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s22] 원문: "이 사건 소멸시효 주장이 신의칙에 반한다거나 또는 국가가 소멸시효 완성을 주장하는 것은 신의칙상 제한되어야 한다는 주장을 배척한 것은 정당한 것으로 수긍할 수 있다"

**미증명** (rule_gap): 상고심에서 다툰 것은 종전 대법원 견해가 법률상 장애사유여서 기산점이 2005. 1. 27.로 늦춰지는가와 신의칙 위반이다(s12, s22). 규칙은 '권리를 행사할 수 있는 때'(민법 제166조 제1항)에 따른 기산점을 담지 않아(rules_notes), 안 날만으로 Lapsed w를 증명하면 다툰 점을 건너뛴다. 원심 a34를 늦어도 1999. 8. 31.에는 알았다는 전제로 받는 것은 다툰 기산점을 그대로 받는 순환이고, a34는 그 날짜들부터 3년이 지났다고만 할 뿐 안 날이라고 적지도 않았다. 소 제기일(2007. 3. 23.)은 원심 a34에서 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임기만료된 국공립대학 교원에 대한 재임용거부가 불법행위임을 이유로 하는 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [원심 부산고등법원 2008-01-30 선고 2007나18102 · a34] 원문: "2007. 3. 23. 제기한 사실은 기록상 명백하므로"
  상급심에서 파기·배척되지 않음: 상고이유는 기산점(종전 판례가 법률상 장애인지)과 신의칙만 다투었고(s12, s22) 상고가 기각되었다. 소 제기일은 원심이 기록상 명백하다고 인정한 사실이다. -/
  f2 : w.claimDate = some 20070323

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20070323 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2008Da15865
