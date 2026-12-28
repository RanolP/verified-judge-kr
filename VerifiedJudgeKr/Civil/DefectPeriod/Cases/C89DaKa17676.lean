import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1990-03-27 선고 89다카17676 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1990-03-27_89다카17676.md` (sha256 `2f8ee9615842baa7…`).
문장 대장: `docs/sale573/ledger/89다카17676.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C89DaKa17676

namespace I1

/-!
## 쟁점 89다카17676-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "민법 제573조 소정의 권리행사기간의 기산점에 관한 법리오해로 말미암아 판결에 영향을 미친 이유불비 내지 이유모순의 위법이 아니면 심리미진의 위법을 저지른 것이고"

**미증명** (court_undetermined): 대법원은 기산점의 법리(확실하게 이전할 수 없게 된 사실을 안 날)를 밝히고, 1985. 1. 31. 무렵 그 사실을 알았다고 단정하기 어렵다며 파기환송했다. 확실하게 안 날과 기간 도과 여부는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지의 실제면적은 294평방미터에 불과한데도 535평방미터로 공부상 잘못 등재되었고" -/
  f1 : w.basis = some .shortage
  /-- [s8] 원문: "피고는 1977.9.1. 그 소유의 임야를 택지로 조성하여 여러 구획으로 나눈 다음 그 중 일부인 이 사건 대지부분을 평당 5,000원씩 원고에게 매도하면서" -/
  f2 : w.contracted = onDay 19770901

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .shortage
    contracted := onDay 19770901 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C89DaKa17676
