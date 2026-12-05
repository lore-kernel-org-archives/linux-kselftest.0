Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469025;
	b=titfEqSBkdXviYCQ3ADXUkGXD28saYhePlUrkN+iYYt9oV6+4t0r2buOX1AVP75Vju91
	 JeysYw8PXUcYs1sEYMsZWGfyH9GLJeZMnKSPZnC6pgGiqg9FxgKepzhfcqBnRvBqV/58g
	 2rkdd/q99Jx4VCBj9w4ZX1Vs57hHumZZ3EdS4p/9MrVxyur0gRGFSx9TLk+8WfhXRXala
	 Sos5oak/IAtTpF9N5aWsrtZRxzbvXnVXmem5obnpibhEz6Z0HxVJrrZ5rATq9QwIqXE7K
	 Q+ZZ3IMqaBskdqQn0rxJL0xveEtm5ox9o3Bj4jtliYVKM9MQx/Xywn66EeBNDsdABUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JrQ4VE2i8X+ACgrZRqmJKyTO9ebg68jZV5qQkA59cJE=;
	b=iosAIzIE7vQ0zaEbHQo9y/+NptKNrVp6wpVfJrEFZdrrWOSr4CcIaHgyWe22XsSefj08
	 qaFv77CzGtoLiQwRZ0Bhnla4dErCbtwRsEEOuzkZpSb9tjRSpA7V7+B0di9eMRVCETUrR
	 aACOra5mjYAAdaB9LuryJ/zkRNBUIwQPn57925FMRPuNAkzbHlV8XiFvY5MMJcz39GZt2
	 FqTKmFsCYMz/GUbY/PpeIgni4Asmg8VvfyZA5r50HRLTH7jK3FyBnERaT9R5gm0OsoqID
	 D4HXC+ehoVuD20TX24Bm3Yu8NwI1xKyWeVX7A50mWa0w0+u1dR28u2QmynVYubgc0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8lXY1+2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC3F606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 11:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8lXY1+2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so14938955e9.2
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469023; x=1797073823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrQ4VE2i8X+ACgrZRqmJKyTO9ebg68jZV5qQkA59cJE=;
        b=S8lXY1+2w6T/YeMDwsP9AEVqmwrXfP2jao7D+QXO8L2gMgGUqha1IMAOLJOJBwKAbV
         T4O97GsQl4MXJg8DKwiPFtoTi9gpXh3OZ84T0JU6m+8Z1M0yfqHYTE157KAlTXOxWcTR
         QnlE2DwFmEbNBjmg3UtE/ZxI1S8WruGVVEQROVIZfYOJNTLu8q+QqocIU0hmPpH6230Y
         drPI1x7iUYFWQkdUtJzfpZJNtrKGXCLp+ORsgBDct4Clp9JVmI0TwzVa51Hux9nVXmxP
         2v1g/MmbnhYRZbcZkA+mauLq1DfBrX6X82/IVQhP/9QUI7XC1TTj5TBzJjIoAdqOfc/B
         N6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469023; x=1797073823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrQ4VE2i8X+ACgrZRqmJKyTO9ebg68jZV5qQkA59cJE=;
        b=Y+IolNOONtPPzvuvl3ua0+cO0UFMmnd+5vcoP9dXNZUx86oe4EUluk2I38RU2a17Qy
         Ap3U2/uq5XTFKsyhzMTPhot+OB25OA3SPxyEsaZu5YJctdXaimL+sobNPKcy7YtPg/wD
         dcvDaMQvOxs0fbF/8Znkvxpk/bvgLwBKcOzfKt7I/6ycCStvx5zmZge39lB0Ny7tZhqX
         56Rnxi1BOWQOaQ7Zx5SVghShAwTO0wZXC+SmraiVAkVo6Xcvp0D++QQ1E2r0FryfKSdo
         YM+F9nnb8LKF4nzdxHTHVmc479ExEUBCA49KwFbWP/p6vUPlBx5J9CZ3Jli6UqsBntdT
         Nydw==
X-Forwarded-Encrypted: i=1; AL+hErEa39kU/C53gd3SHzjDGA0FWaA0R5VgxRVRz2W/YqTcdg51IJ6oQHlQSVoM9LvO10YoO8yLwYsu38Wb3sU7Pkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qj1wxJXSvAYz6TKUOPH2CBgI1Ev+WyEf1e56F7O5Qjb2m3oez
	aS7ZhFjQsoVnLC6bK/PTd/GKrIkN8/90ax0pky5zEDGZOjFveqS70ebe
X-Gm-Gg: AZFdTZfuFUiyNUST/Uj+slxPqYAG+GCpcPpidmCqO+9hUF4m28ZekW7sFLGbFdis91c
	nzm0MJXyrHgShxbN1u8uKkPYJYWW50luqjIJ4bzqT8nKT6pO4x8DqDH3t3xsdN4qStaKtk+CHdp
	S0Cz6GLXR29uj5M6IAOpvbNyAGD9pOzEjs2E6YQrjm1UglfYxPqxRtLwg6/nMSdBieRz+A3YRsv
	phOGDQcisvUWzwayFJXnRicnofi2XaugxaCmcV8rFMeHVtRRFab2/QsD62npcHIKRyfLyxaZGFh
	En2A2noZ71Z2vH7kvcdQLFf1QHgoK+FBYln4qHHD0bpSXuh1GRfeZ8vLaHzfekmK2p+RS4PswMm
	6ete40s2eR+j/aPEndtsc/8xIwr5vAlWQi/mcJ8XLO13UkpKabSoHUJC1pTAcMGnKfo66zNAoW5
	pZ9cVNLZJthesndEs/56W6RrRySn8GiInEFsp9h+PkdmEU90e5NzcqHgokRzzNNhMdaJhOBYT3N
	LOipWiFbqujG54+0ufxwWE0Xthr0ztt40weefkRH2xf4z03rn8NOl+6mj9V4E8+s2iAZBb20yHO
	7geaqzVb70HJ4aW2/ecNtY3x7FQlwwp/ZzPNEILVjCiA83SjhxSX7fU5ntsnsJEmXi4SOIg=
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr86130655e9.30.1796469023176;
        Sat, 05 Dec 2026 03:10:23 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm132678725e9.14.2026.12.05.03.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:10:22 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Charlie Jenkins <thecharlesjenkins@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests/riscv: Rebuild mmap tests when mmap_test.h changes
Date: Sat,  5 Dec 2026 11:10:04 +0000
Message-ID: <20261205111004.1939379-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Both mmap_default and mmap_bottomup get their layout check from
mmap_test.h. Reversing the comparison in memory_layout() and rebuilding
still gives two passing tests because make leaves both binaries in
place. Forcing a rebuild makes both tests fail as expected.

List mmap_test.h in LOCAL_HDRS so the common kselftest build rule
tracks it for both binaries. Drop the unused rule for $(OUTPUT)/mm,
which names a nonexistent mmap_tests.h.

Codex helped find the missing dependency, write the fix and changelog,
and compare incremental and forced riscv64 builds.

Fixes: 4d0c04eac0c2 ("RISC-V: mm: Add tests for RISC-V mm")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/mm/Makefile | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/riscv/mm/Makefile b/tools/testing/selftests/riscv/mm/Makefile
index 24122453e..84dab2755 100644
--- a/tools/testing/selftests/riscv/mm/Makefile
+++ b/tools/testing/selftests/riscv/mm/Makefile
@@ -9,7 +9,6 @@ TEST_GEN_FILES := mmap_default mmap_bottomup
 
 TEST_PROGS := run_mmap.sh
 
-include ../../lib.mk
+LOCAL_HDRS += mmap_test.h
 
-$(OUTPUT)/mm: mmap_default.c mmap_bottomup.c mmap_tests.h
-	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+include ../../lib.mk
-- 
2.53.0

