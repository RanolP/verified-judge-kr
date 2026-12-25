# 독립 검토: metro13 `branchIsMovedHq`, inh60 `CorpPriceExempt` 시행일

2026-12-25, 에이전트 검토. **사람의 검토는 거치지 않았다.** 대상은 `5ec8f7e8`의 커밋 `c89231e0`, `52537171`이다.
병합하지 않았고 규칙·대장은 바꾸지 않았다. 컴파일은 저장소 밖 임시 복사본에서 `Basic`, 두 `Rules.lean`, 반례, 해당 사건만 했다.

## 결과

| 항목 | 판정 | 걸리는 증명 | 내려갈 수 |
|---|---|---|---|
| metro13 규칙: 대도시 밖 본점이 들어온 경우 | **틀림** | 지금 결론이 틀린 증명은 없음 | 0 (89누7207에 인용 한 줄 추가 필요) |
| metro13 2008두18496 전제 a2 | **틀림** (인용이 말하지 않는다) | 2008두18496-1 | 0 |
| metro13 그 밖의 네 증명의 전제 | 맞음 | | |
| inh60 시행일 | 맞음 | | |

틀림인 증명은 1건(2008두18496-1의 전제)이고, 내려갈 증명은 0건이다.

## metro13

### 조문·법리 — 같은 대도시 안의 이전은 맞음
- 84누687: 지점·분사무소는 "본점 이외에 따로 설치한" 사업소다.
- 89누7207: "대도시내에 본점을 설치하고 있던 법인이 당해 대도시내에" 지점설치등기를 했으나 종전 본점을 폐쇄하고 설비를
  옮긴 것이면 중과 요건을 결한다. 98두11786이 같은 법리를 적고, 종전 본점에 설비가 없었으면 이전이 아니라고 했다.
- `.branch`에서 `branchIsMovedHq = some true`를 빼는 것은 이 범위에서 맞다. 89누7207-1(서울 → 서울)이 이 값을 쓴다.

### 대도시 밖에서 들어온 본점 — 틀림
- 두 판결과 규칙 주석은 "같은 대도시에 본점을 둔 법인"으로 한정하는데 코드에는 그 조건이 없다.
- 반례(`outIn`): `eventKind := .branch`, `fromPlace := some .outside`, `eventPlace := some .seoul`,
  `branchIsMovedHq := some true` → `¬ TriggerMet`. 같은 사실을 `.relocation`으로 두면 `RouteOk`가 증명된다. 곧 대도시
  밖에서의 본점 전입인데 지점으로 등기했다는 이유로 중과 계기가 없다고 나온다. 커밋 전에는 지점 갈래가 섰다.
- 고칠 방향: 배제를 종전 본점이 같은 대도시일 때로 좁힌다. 89누7207에는 `fromPlace = some .seoul` 전제가 새로 필요하다
  (원문 "종전의 본점 소재지인 서울 성동구"). 전제 없이 좁히면 그 증명 1건이 깨진다.

### 전제 인용 (판결문 전체를 읽었다)

| 증명 | 값 | 판정 | 근거 |
|---|---|---|---|
| 84누687 | `none` | 맞음 | 본점은 경기 화성이고 서울사무소는 분사무소라고 했다. 본점 이전을 말하지 않는다. 다만 서울사무소에 본점 부서 일부가 있었다 |
| 87누356 | `none` | 맞음 | 본점은 1979년 포천으로 옮겼고 서울 본점 자리에 남긴 사무소가 지점이다 |
| 98두2737 | `none` | 맞음 | 본점은 경북 칠곡, 대구 주유소를 지점으로 보았다 |
| 98두11786 | `some false` | 맞음 | "사실상 본점을 이전한 경우에 해당한다고 할 수 없고". 이 사건의 다툼 자체를 원시 술어로 받았다(사람이 볼 것) |
| 2008두18496 | `some false` | **틀림** | 인용 "분사무소를 실질적으로 새롭게 설치하였다고 보아"는 본점 이전을 말하지 않는다. 판결문 어디에도 그 판단이 없고, 주사무소는 실제로 같은 부동산(종교시설 부분)으로 옮겼다 |

- 2008두18496은 필드 뜻("말하지 않으면 none")대로 `none` 전제로 바꾸면 된다. 결론(숙박시설 부분에 분사무소를 새로 설치)은
  원심 판단을 대법원이 수긍했고 `none ≠ some true`라 증명은 그대로 선다.

### 값을 모를 때
- `none`은 `≠ some true`이므로 `none`을 적은 세계에서는 지점 갈래가 선다(`none_pos`). 필드 뜻이 "판결문이 말하지 않음"인
  설계다. 전제에 값을 적지 않은 `∀ w` 정리에서는 긍정도 부정도 서지 않는다. `none`에서 부정이 서는 길은 없다.
- `2003두6566`, `91누10619`의 `none` 전제는 미증명 쟁점이라 판결문을 읽고 판정하지 않았다.

## inh60 `CorpPriceExempt`

- 부칙 원문과 맞다. 법인세법 시행령 대통령령 제19891호는 2007-02-28 공포·시행("공포한 날부터"), 부칙 제18조 제1항
  "제89조제1항의 개정규정은 이 영 시행 후 최초로 거래하는 분부터". 직전 판(제19815호)의 §89①에는 "최종시세가액"이 없다.
- 경계: 2007-02-27 거래는 `¬ CorpPriceExempt`, 2007-02-28 거래는 성립한다(`before`, `on`).
- 이 술어를 쓰는 증명은 2016두63439-1(`¬ CorpPriceExempt`) 하나다. 거래일 2012-05-24이고 양도가 8,800원 ≠ 종가 9,200원이라
  날짜 조건에 기대지 않는다. 긍정하는 증명은 없다.
- 남는 점(판정에 넣지 않음): 시행 전 거래는 값이 종가와 같아도 `¬`가 선다. 그때도 거래소 가격이 §89① 일반 시가일 수
  있는지는 확인하지 못했다. 제167조 제6항(제18173호) 부칙과 2012년 뒤의 §89① 개정은 열지 않았다.

## 재현

`git archive 5ec8f7e8 VerifiedJudgeKr docs/metro13 docs/inh60`을 임시 폴더에 풀고 `Basic`·두 `Rules.lean`을 빌드한 뒤 컴파일했다.
아래 두 파일과 `Metro/Cases`의 `C84Nu687`, `C87Nu356`, `C89Nu7207`, `C98Du2737`, `C98Du11786`, `C2008Du18496`,
`Valuation/Cases/C2016Du63439`가 모두 종료 코드 0이다.

```lean
import VerifiedJudgeKr.LocalTax.Metro.Rules
open VJK VJK.LocalTax.Metro
def outIn : World := { World.base with eventKind := .branch, fromPlace := some .outside, eventPlace := some .seoul, branchSubstance := True, branchRegistered := some true, branchIsMovedHq := some true }
theorem outIn_not : ¬ TriggerMet outIn := fun h => h.2.2 rfl
theorem outIn_route : RouteOk { outIn with eventKind := .relocation } := ⟨.outside, .seoul, rfl, rfl, by simp [InMetro], Or.inl ⟨Or.inl (by simp [InMetro]), Or.inl (by decide)⟩⟩
theorem none_pos : TriggerMet { outIn with branchIsMovedHq := none } := ⟨⟨.seoul, rfl, by simp [InMetro]⟩, ⟨trivial, Or.inl rfl⟩, by simp [outIn, World.base]⟩
```

```lean
import VerifiedJudgeKr.Gift.Valuation.Rules
open VJK VJK.Gift.Valuation
def t (d : Nat) : World := { World.base with toCorporation := true, unitPrice := some 9200, closingPrice := some 9200, baseDate := d }
theorem before : ¬ CorpPriceExempt (t 20070227) := fun h => absurd h.2.1 (by decide)
theorem on : CorpPriceExempt (t 20070228) := ⟨rfl, by decide, 9200, rfl, rfl⟩
```

## 고친 결과 (이 절은 독립 검토가 아니다)

위 검토를 한 에이전트가 직접 고치고 확인했다. **다른 검토자도 사람도 보지 않았다.** 위 표와 본문은 고치기 전(`5ec8f7e8`)
상태다.

- 2008두18496-1: `branchIsMovedHq`를 판단 전제 `some false`에서 "판결문 전체" 전제 `none`으로 바꿨다(`41be1c88`).
- 규칙(`8112b4f4`): `MovedHqWithinMetro`(본점 이전이고 `fromPlace`와 `eventPlace`가 같은 대도시)일 때만 지점 갈래를 뺀다.
  89누7207에 `fromPlace = some .seoul`("종전의 본점 소재지인 서울 성동구 …")과 `eventPlace = some .seoul`("당해 대도시내에
  본점을 이전하였다") 전제를 넣었다. 뒤 문장은 서울을 직접 적지 않는다. "당해 대도시"를 종전 본점이 있던 서울로 읽었다.
  다른 사건은 새 전제 없이 증명 전술만 바꿨다.
- 시험: 대도시 밖에서 온 본점은 `TriggerMet`(`outside_in`), 서울 → 서울은 `¬ TriggerMet`(`same_metro`).
- `branchIsMovedHq = some true`인데 `fromPlace`가 `none`인 세계에서는 지점 갈래가 선다(`unknown_from`). 값을 적지 않은
  `∀ w` 정리에서는 긍정도 부정도 서지 않는다.
- metro13 사건 99개가 모두 컴파일되고, 증명 45·부분 44는 그대로다.

