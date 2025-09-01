package com.leetcode.app.judgeworker.service;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class ExecutionResult {
    private String stdout; // Kodun standart çıktısı
    private String stderr; // Kodun hata çıktısı
    private long executionTimeMs; // Çalışma süresi (milisaniye)
    private long memoryUsedMb; // Kullanılan maksimum hafıza (megabyte)
    private int exitCode; // İşletim sistemi çıkış kodu (0 ise başarılı)
    private boolean timedOut; // Zaman aşımına uğradı mı?
}
