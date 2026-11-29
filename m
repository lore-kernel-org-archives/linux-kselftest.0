Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924850;
	b=feYdPiUnZGV3TiqkSEuMBwZxL/1FPujoueD+2UnFgQqv/QeW+A8BfGVC9JycSDlaslCe
	 koOaDMyRAiPEggVINedwfA5wFt4nGXNXidEdp3MdPxyJr9/fRKzMoHv3PrueLgtYDda2h
	 XCYySPz1TlVn1QDS3XBrfJQ86bxd8mD7D2nsvdUauIpu3+Xt9FIeaUcddwV9xCqzUUiRh
	 ZUYULZPm/xh6M517c4EakcwN5p653SyIDD6G0jrZuuSO3Mc0ZCQr4kY9t6WFXQci429ij
	 +rS4A3jrP1rOjG0d5F0gJKYaYIn2UtNY6JEEWEfxjSWG7P43i5rPcQhMCdnwto57wFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
	b=4SiOJcfwboPLY51Um+7ytLNdeW67DaHTflyKHf4xqvNKvI6zHuNrU8R2pW5kxKXuNuTm
	 98dWBG0e3m2IAGxJIL5xgr6if3Mti8FaZAJs2XHCKoIvWQ2uE8pEZ0KvdX32ZN0nbKvYL
	 4RGuXW2BxvtD0+V4iLsq6/Txx0LBHuqwCDy7D+G7EU+t4/tWrYdrjBE7ZMaZxz+YOQ/NT
	 ertuRbRY4FRGADrN2XtM+LqDgctp1c8i5ZkyFKl0rhs2z2FI53/LKu1fAa4ziNtF6u05I
	 Jc3vK3itC5lzyZgG03ursrjnBP6+gOMtvHESrko9qJt1e/3RE3s5V8vMh/15Xaih+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUFKMuP8;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E284606A32D
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E284606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUFKMuP8
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949680e6d83so860195585a.3
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924849; x=1796529649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=RUFKMuP8AEKB4hr/UFu/EPpCz1xZEBVbzEmnhA507kOWNi/n6oYAvvQtR9NnLXiePr
         CE9/8BMfNAiUVAInPIttZ7ZCDrpfz7Bjzgwak+pqjxnW+yaNy43HHSSPnQ4YsyyTFutj
         fhDn8U3M8JB5iMxv0UhM7mZ7tGEw/OoxzTRGtd2jGoFmFm1C4/knKi83z3mHUohY/QKh
         0m7Njr11DsZPQLIipP6pux2pqR/pGevxghx5EiwryiuEMQlqHf/Yh3yDXWPOWCUA67G5
         rMMgtQIhpRO+6I5aCgLo2GB2fgNh63153R8CAIKlQBaZoea6ACNAWqz/9FyuUrflAzy7
         GYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924849; x=1796529649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=jickZQcJyjg5ZZ+jIk9OIWMZWv406uE40Xabi8KCFJ4YG7ErWdVxTNcW6wZGAzctHu
         I0y8rcrZ672JubOBpDRty04yNdaAhjE8RgnbguNEaUbV16xQnF3dHBLuGuZgraj2rq+h
         UNPt9vPfO9CrdmJzXcIs1Ml0ycLs+/YSBlg5GyIWmJuPD7cuJZjJGmfQxH9LOLEL5AaA
         sqgDDYcVzTsmVzvgGCQTThvbudyjCIrm8jWLubb/CF388XaGWaOcJN9RL+sNR2ATO9lW
         RaQrvUe3Ttvis8TfqxJqYjPU3RYS3J4wvDL/sL9xdbndsGRDmDExEwjDcZjcicWlBi14
         buaQ==
X-Forwarded-Encrypted: i=1; AL+hErF5/Yr2a5PePZXhsfcasmvWf8lWNzDEf32rqmE+lVbIV2HvEaEJVT/9LQP32iqi9XE3XxcTFGIFg9k8fNc3gS8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jx0h/CL71kyf87eChsIKUusmW1Rx7V4SkD8xuay/PH1W8CxcI
	oYWlPz/OIEBmUqfPw515fF5q1zFlOqdc1Uuy8EFHNGOdt9d2/hQIDPL/
X-Gm-Gg: AZFdTZdfRiCZ/TnCaaLPpY9tFgy75VpqBebugRlyy/AsPv2Pd2jOSGCWvQOYAMI8qtt
	DgnVTcDmoYDpMNEjdqozY4vCzdQo1LViKYDAaCA4wqLY/daOSamCtf5m/Cd1CMxQIwKp8IA2U3F
	w5gUGSgG1ymW8k4REkFqsqFMrDC/iDa2+vgdVCFX+YMCcrFB+MrPsuyB8/yIiGrb0JJhfj2guDd
	RNsMAVlhWc8JEu6EsgmqrPVDJuS8jnDSK0L5eKWkSIXF0TRsJLJT1Jhps3ZgSo3IvluFbD187Km
	QkbX1dlp367eFaCglMJg3+EJdiGM4AC9VplrEM6S3f+WLOt/lBf5UXc457+3zozPi69xDcD0Pbg
	6DKKktrgqeH/KqKiqplSOCKTxB2/f0/6lXYE0A3U9dLBDCFAwgeBKrcAsqfsb+GGpMfslmnOK6R
	7LWlBKmqpo9dxr4BLE1/kWHaevymYpWE01e3iOjajk3k9odIUVOmkHfM/S7w4dKGe+eKqCCS+i6
	ecCgK9QBaCl5SD0s8cdlD7jLW/mQ21iwHRKy4g4Sf1fImJC/p98zgkrC9t1fXAXKoNwZF9PV6cW
	2tV3mPst8t7OApbRFYlqEKUOMe6uCZdQI4dClj9iJ+N5g7DM0aZWUlm1Tl/P/FqZqcIlU+3gB3c
	a57Bc
X-Received: by 2002:a05:620a:8001:b0:93f:2aa8:c555 with SMTP id af79cd13be357-949ba9fdb81mr4863413285a.57.1795924849108;
        Sat, 28 Nov 2026 20:00:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2224162185a.35.2026.11.28.20.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:48 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:40 +0300
Message-ID: <20261129040041.37139-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mkdirty writes through /proc/self/mem into read-only PTEs and expects the
kernel to force the write.  That is only allowed when the writing task is
tracing the target task, which is not the case here, so on a kernel with
the default CONFIG_PROC_MEM_FORCE_PTRACE the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission once in main() and skip the two ptrace write tests at
their entry when it is denied.  A kernel built with
CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
still runs them for real, so a genuine failure is still reported.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

The remaining subtests do not depend on the forced write and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..427436330d9e 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -29,6 +29,7 @@ static size_t pagesize;
 static size_t thpsize;
 static int mem_fd;
 static int pagemap_fd;
+static enum proc_mem_force_write foll_force;
 static sigjmp_buf env;
 
 static void signal_handler(int sig)
@@ -91,6 +92,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +134,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
@@ -350,6 +361,8 @@ int main(void)
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("opening /proc/self/pagemap failed\n");
 
+	foll_force = proc_mem_force_write_probe(PROT_READ);
+
 	/*
 	 * On some ptrace(FOLL_FORCE) write access via /proc/self/mem in
 	 * read-only VMAs, the kernel may set the PTE/PMD dirty.
-- 
2.43.0

