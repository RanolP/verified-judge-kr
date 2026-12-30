import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2002-09-30 선고 2002마2209 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2002-09-30_2002마2209.md` (sha256 `0cc3e3cd8eedc7b5…`).
문장 대장: `docs/seiz246/ledger/2002마2209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2002Ma2209

namespace I1

/-!
## 쟁점 2002마2209-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s10] 원문: "위 채권에 대한 압류 및 추심명령이 정당하다고 판단한 원심의 조치에는 채증법칙을 위배하여 심리를 다하지 아니한 채 사실을 오인하거나"

**미증명** (court_undetermined): 법원은 예금채권이 사립학교 기본재산인지 심리하라고 파기환송해 결론을 내지 않았고, 기본재산이면 관할청의 허가 없이 추심명령을 할 수 없고 불허가 등이 있으면 압류 적격도 잃는다고 했다. 금지되는 부분이 없다는 규칙(depositOld)은 기본재산이 아닐 것을 요구하는데, 그 여부는 심리할 점으로 남아 전제에 둘 수 없다. 그래서 규칙도 결론을 내지 않고 법원과 어긋나지 않는다. 기본재산인 채권에 대한 추심명령의 허가 요건은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 예금채권" -/
  f1 : w.kind = some .deposit
  /-- [s6] 원문: "2002. 1. 2. 제1심법원에 재항고인이 현투증권 주식회사(이하 '현투증권'이라 한다)에 대하여 가지고 있는 이 사건 예금채권에 대하여 채권압류 및 추심명령을 신청하여" -/
  f2 : w.filed = some 20020102
  /-- [s6] 원문: "제1심법원이 같은 해 1. 7. 2002타기3호로 위 채권에 대한 채권압류 및 추심명령을 발한 사실" -/
  f3 : w.ordered = some 20020107
  /-- [s6] 원문: "채권압류 및 추심명령을 발한 사실" -/
  f4 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    filed := some 20020102
    ordered := some 20020107
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2002Ma2209
