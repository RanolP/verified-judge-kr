# verified-judge-kr

한국 법령을 Lean 4로 형식화하고, 대법원 판례로 그 의미를 보정·검증한다.

- 첫 대상: 법인세법 제52조, 시행령 제88조(부당행위계산의 부인). 설명은 [docs/cit52/README.md](docs/cit52/README.md).
- 결정과 진행 상황: [docs/handoff.md](docs/handoff.md).

## 빌드

```sh
lake build
```

Lean 4 core만 쓴다(Mathlib 없음). 툴체인은 `lean-toolchain`에 있다.
판례 사실관계 표(`scripts/cit52_*.tsv`)를 고치면 `python -X utf8 scripts/cit52_cases.py`로 Lean 파일을 다시 만든다.
