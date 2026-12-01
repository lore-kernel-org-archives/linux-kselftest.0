Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152614;
	b=vKjbHqnSWYHGZuvAgWzqaAtvky0MuRRWKHs5v53Rr6TU/smY9DkVbRiJl4ZW7ZyGFSu5
	 BSqAvAbbkYJPMahwqXOP2NkuVYN/y5rjsfHlh5iPUQmdJ6TUuJRbD4Yp4iihPEVisb107
	 l+fKw+n5uCREYNp6aZYhygRb6qREbJ5Pxpy4CVCM/hWL+3Eg4ZvfoRfPq1LeMKLTvx3Q2
	 Sd3DWVmQHYAMeqvqQLHP2rdy1IHgNOF9TP1wBJ/Y29mzxlVfQtg3n8u28yV9aN3WtDIqS
	 iDycK/4ZgCc5xxhCjaLlJCTvSf52H2v6TJWGzyfdYL7i8owrHxjCD9sAYNcTL0F02SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
	b=f9GX/hrwjd2nuGY+njU6ANC+XZFntZ9PQ6TnZ5NP3ffoWwu5tqgRJRo6o81HxTgkmZXn
	 QNm37Y6iJ+7s2LvCWXrtTE2RteVweocX6pT22REGw3OHSkK8ZsoCH/IcpYEcsgLD1thrT
	 1V1u13Gf66Oesdl0RTQtdOZhpyeWLHlXGxe6/criTkHIV4DCwLP04kMjP7UDU7CKCnCSs
	 jDbjnmXPhmN+Q0NnRigf5lv/SxYBz9zvsvSa0DEsdzPeh1gFM3Dy9dvD5JNFpTqIvDern
	 NzXsu87F4n1d7Dk7ywKKACYcl5mIg3t3dfLTvvoh3RpxE4ivfRNpPmQihOjZQdz3RtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYaFaKcr;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98535606A322
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98535606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYaFaKcr
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5366ae57896so123124181cf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152613; x=1796757413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=dYaFaKcrug80jrhU2ghOsKDcmc97uzJ35Wn30rWR5rx8a5B0FjSYl7Jvbbc90DFUKH
         32JvQffF83owx0nK7IdflPIqh+PgSuf17hCi23Zs1kWEb76YQKr8cz7VCK18R9qc8qtv
         dtURwVjx5Li6uF1tJossLjVMd2Q6WBed1cGbgHG9EGMJlgaAoTkRb8qASbZdjnCl1KgV
         23rJaW+gj1ewfGHNlJ1P+6bj1B2AaYAU9BluhwkaUlndJw79aqE5TXvcSnN/jR6UDBOU
         ISDoJZa+aY9QHnQ2sHCZwiB3M7n408chFaQ8HZQ0hbwkwH5MWb+R2VHwYhBihmSbLnY1
         wrvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152613; x=1796757413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=AT9WPp5VvL5b9DgsbtUnZfvPpeSPhBUd120byKuk5jCqgQWsEy/Vff0l/vEdpLE3x5
         J4UdpW4eC3qJESZ5sbdg12PQeUdgUQQRDLFpq6VeExAE1vgwIWKUFY0sNv67Y6N+ZtFF
         A6DuptHQXEFgg9Yk8UjYDbgJWuUwyJo/23v+K9Ix3PkNAMBaAilPopm6WJwMIx57b11g
         UNucFVsS5bF21sbf3dY/GEwynl3Cc9YKZmqnTx1B6Clz5I8w7H2XxzilIyhCqx17L5D+
         hZ4h96DJ4uAjXtyWIM+8ZWdVgcWJA84WIcVmK4PhmNB0hLL0QdQbZj+VMRyFpvs+oCpl
         4l6g==
X-Forwarded-Encrypted: i=1; AL+hErECZKq7U4/8+fHf44JPzzek1h2EMCTOIBgWxcNFmS7yPiD/zktc5FtGWC8Yu4fan/9hp5em9GWIf8vgbBB5l7A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C6tqO1UUoO2bmgFbV5UkPKt9t/jQaHf6mPFSaXAhgzljyoBfY
	Kgm5gA/S77NzWt1mmzGAcnv55Mmj2ZF8bOd0+TuR6Vcs0Re7y55rTj7u
X-Gm-Gg: AZFdTZfmM+F4P29fwyo9agsPk0h6ZeFEXgC6TIOcqKnAKfJndn+mxrh/+8AD6uHsRte
	P17zBU93hGHPV9WEezWAM5YmrdNYumvatN4WtM1A7S304cgbrjm4bILxWXswy3meXW+fsYtYzkH
	2AsWbm2qLC61p8j/GSmcFgXI0F+RfryG6iuuoBM/G+pPD7zOR2ilz8tqvfi4Tf9H8O/Oaulxw50
	47ABQFH5NN8jgrhR0MXDSjBblfK3YPsM3bIXLfWHyJti7tNkrSO90WGV50a+G5kLjiuJ0kon/PE
	Kcy8KnbOAD+PAsvbvvJKjKgfqxpAXbVeQz52H40EQmaXBq5Wfodtvu93O2YS5G97EN6w9aRnjAR
	+9WqBMNET/BDMA2ZKux+SWOhr88udPIco3CTPBP0bRhmh5RX1rXh8dECfw97GL14jqM8aeHR7zp
	LSHekA38hei060rIpwBnLxDIobzbBLNa0kQDpbdiIbh81GCMlFHd+p29+BLnk5ZS6zo8kKqMun2
	+1t1KDFx7g3rgc74hdlHl6hd22aIOPp/edarA2dWHrSF0c1QXpkuwFeS5zh6cax0fdvzwWMdaJm
	famkEt7lcUEGcNKCPQbz4A+sfiOFbJ13s6Tze8nckCU53WRceixafZYDa+4vT2+E59CsvGq0ed8
	Ceesq
X-Received: by 2002:a05:6214:820e:20b0:921:3004:7f46 with SMTP id 6a1803df08f44-92134af9247mr570568626d6.53.1796152613578;
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm332498256d6.28.2026.12.01.11.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:42 +0300
Message-ID: <20261201191644.44219-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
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

Both ptrace write tests fail when the kernel does not allow forced writes:

    not ok 1 write() failed

Check the permission at their entry and skip instead.  The other subtests
do not depend on it and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..f6f50016cf5c 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0

