Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142373;
	b=lJV7a7Jlz8kWU0u/DJkJhSFA8Sh+gYM/NiPZIpGqOM43gkoe0AJg7X9/gCmJjJR4QVRY
	 mRrPgqCgb/DKLJeeFPk+69Kq6JyHeOhRGVWAcpKL9SJ0d6PDQCZ2hU7PfQhtGb+eJgwo+
	 UKqSlyqAjjfoq8tO5NDwwYLJVVhc7UoctC30CmbKdC2zPn7iAv3SL9CBe8aBJzlwSoNb2
	 Nig3P+gltN7wvb7UrQW3LwHVH3ddo+0glA1NS/Hqb6OzPzzb3MZ7zhb5+sj970m8viHQ6
	 Z7LgATpukD642exMKWfOszUottlhCqeUFh3RMWUxrDoMt0CVY4TNn3ntNELaGuTrCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
	b=VJVUt/3+SYnFp+cdb7iBKzcUZ4hKgog7aI9i3m9ikNVkX4hFEJG+84nVIFCbD57So7AZ
	 fndriRfUAYSelfuICBApedIhlUdtnH1jNErSyFXuKhsz7C9zunLz13yoFi38m7IOeMKVQ
	 wnXuyTLByQ6nI9FzOGUcrMQgdArRXuzv4gFGyink21I3+MnBIOs5yfEOhln4UTs1yRsIJ
	 J+7S1YDqjaKq03rHLY2qZA6VkROWhSDMNFez1TEqRcBeur1dobyT3LrIstqKyCQfcHPFB
	 wJ6JwljV5tFJ4De+r89SKnvA8DxVzYoOpnJQ2T67/xV+BxUpplZS96MEauJNMxNko5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACqG0tt;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A226606A692
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A226606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TACqG0tt
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9496317b730so1343545985a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142370; x=1796747170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=TACqG0ttCK0HMARsZ+4HuugjN/5OK+k6Vqhb7V6VXA2SpnMXZswF730xGUh53XKVtA
         Q6Av6ymQAgo5u97dPqy97BIxVh/O+Jl9gsNbgdpB8DqI3yP9kGlTAkMgyg2/WBVNVU2Z
         NpFALJTF3otKWZu2spCbh+Ah8KKCpuy9nADwuIVGIXkoGOsQwh11NqmB1bcBi8rJx5KI
         xCcboal4Zifh4ezVXE1p96UfrGhJrxuzblaY9zkPi4TmChdlhDOZ9flYfhqr5u6usv53
         1S9+t35NBuNF0yeZg6E/se96Z3c8XtxwTBRvon+lZF11CgGTGpb08ABOksZZ0RV64wcH
         3v3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142370; x=1796747170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=KdkaHQ978aWs+pMFFH5n1UVI470mEY1JzJhLtyVFhvgH3BhT/9L5nB2syxmfhG0AeI
         oW8nbxsGdQcEpKy7JhjJ/PAdQKxK8zGA/sOZy0H117kwNILMfGZtPcDYhK6TcOTiUy8S
         A4RK8TtruQe7uKeXdEHz1lxiLqm5AV7u2uXe8VBlEVVsFRXvzVDlMzIZPw1V3qPU1WcV
         3/mDEFPALtY/lKWayyCjzHtgEJnY86ARageEjoMmUrWT9xHp6ZuGJorjcs8ujHfQOdfo
         bWaPDyfWu5dVCN0IhdXFOqLTMECVCXyDdwZyC5k4TG15qJDUmMtDWKZitBlZnZnoCA/b
         3iQg==
X-Forwarded-Encrypted: i=1; AL+hErH4vgaXNjMVON9DG57lgTpSb+fI0wylOhaXODPud2QY4QB/5o+V8CwO2hEF3yqgHutPzqZc0YjgG+FVQ6AbrHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z92RdxLIh1Fs/WuT0M9zhlXi2Xs9+0+vPQP8W8QPiB8eAey+jfl
	ii81Gh/+hC/QTDHfyWAD09Sma0yNXH1M0/a7sgQJur2EI90ICZTlO4pM
X-Gm-Gg: AZFdTZc2PJ2p+TrkFSxzoOI/4G4+vhRngZckhEyYydCdz53z7n6TBvtx1Pk+k9BSWwc
	LSbvFbXwojgTPm2Lrg2mEbAmLRRgBQIQaqjTGkmHk/yPhdJQdgZ0QwmFntFKJp0r6XNmAV+/mdU
	Yowlnda4n+Ds+07IT9h+Ql1vW3sbhAPm/Fr8dI5uQYjsDN+8ZDyfaBjVFx9ETgJZ80nTxVpteCG
	GMAu9mVYI2Em7NVdAygyIZ8wIm1GWgDoALbVdMvLiKIBdij9dYq4pYZ3v/W/vMJQdvXNpARF6do
	dtw1FyLu/O7B5cQpsKtVK+T2Rb1x6jME0/1tPBWvTHxM+6wzUcf09mLYx5LVRpkthmrot/C5TaJ
	VN9JqDY96ABynetxEJmNetmhv6MLDulinwFTKSEOXaQ7gNpgadOq48NGxHyCCNrmk8GhNSEaV7C
	AowkNdFDKzxzSu7LhSZurv967PFRZkPHe7Ztq/mJvOgJrdvrzdDVm7F3e3thk1iMpEOfu2qCWo9
	OvQsRl/27G0hwWWcZZM0w9b1Vnpld+yiJTO/Njq3Y3pD7J0Za4oYpIqaXLOmT1lvo9L4ZaQMUuq
	/ZKyDa8QKasfX0wdrVTylTgGsvFGmP7lVDK3p+4SUg6h685BwrQUHSLXV/p5/ySHmO2oWkUboF+
	nCc2RFQ==
X-Received: by 2002:a05:620a:2b45:b0:949:a7d0:9fbd with SMTP id af79cd13be357-949ba9e2668mr6891012385a.41.1796142369965;
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2886665785a.22.2026.12.01.08.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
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
Subject: [PATCH v4 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:25:59 +0300
Message-ID: <20261201162600.42818-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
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
kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
policy that is only allowed when the writing task is tracing the target
task, which is not the case here, so the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission at the entry of the two ptrace write tests and skip
them when it is denied.  A kernel built with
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
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..1b79657d89da 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0

